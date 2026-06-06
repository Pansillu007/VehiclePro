import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/connectivity_service.dart';
import '../../../../core/services/sync_service.dart';
import '../../../../core/utils/network_retry.dart';
import '../models/service_model.dart';

part 'service_repository.g.dart';

class ServiceRepository {
  final Dio _dio;
  final Ref _ref;

  ServiceRepository(this._dio, this._ref);

  Future<List<ServiceRecordModel>> getServiceRecords(int vehicleId) async {
    final isOnline = _ref.read(isOnlineProvider);

    try {
      if (isOnline) {
        debugPrint('🔧 FETCHING SERVICES FROM API');
        final response = await NetworkRetry.execute(() => _dio.get('/vehicles/$vehicleId/services'));

        if (response.statusCode == 200) {
          final List data = response.data['data']['items'] ?? [];
          final services = data.map((json) => ServiceRecordModel.fromJson(json)).toList();

          final box = await Hive.openBox(AppConstants.serviceBox);
          await box.put('vehicle_$vehicleId', data);

          return services;
        }
      }
      throw Exception('Offline mode');
    } on DioException catch (e) {
      debugPrint('ℹ️ SERVICES: Falling back to local cache ($e)');
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List? cachedData = box.get('vehicle_$vehicleId');
      
      if (cachedData != null) {
        return cachedData.map((json) => ServiceRecordModel.fromJson(Map<String, dynamic>.from(json))).toList();
      }
      return [];
    } catch (e) {
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List? cachedData = box.get('vehicle_$vehicleId');
      if (cachedData != null) {
        return cachedData.map((json) => ServiceRecordModel.fromJson(Map<String, dynamic>.from(json))).toList();
      }
      return [];
    }
  }

  Future<ServiceRecordModel> addServiceRecord(int vehicleId, Map<String, dynamic> data) async {
    final isOnline = _ref.read(isOnlineProvider);

    final offlineRecord = ServiceRecordModel(
      id: DateTime.now().millisecondsSinceEpoch,
      vehicleId: vehicleId,
      serviceType: data['service_type'] ?? 'General',
      serviceDate: data['service_date'] ?? DateTime.now().toIso8601String(),
      mileage: int.tryParse(data['mileage']?.toString() ?? '0') ?? 0,
      cost: double.tryParse(data['cost']?.toString() ?? '0.0') ?? 0.0,
      description: data['notes'] ?? data['description'] ?? '',
    );

    if (!isOnline) {
      debugPrint('🔧 OFFLINE MODE: Queuing service for sync');
      
      // Update local cache
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List cachedData = box.get('vehicle_$vehicleId', defaultValue: []);
      cachedData.add(offlineRecord.toJson());
      await box.put('vehicle_$vehicleId', cachedData);

      // Queue for background sync
      await _ref.read(syncServiceProvider.notifier).queueServiceAction('create', vehicleId, data: data);
      
      return offlineRecord;
    }

    try {
      final response = await _dio.post('/vehicles/$vehicleId/services', data: data);
      final record = ServiceRecordModel.fromJson(response.data['data']);
      
      // Update local cache
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List cachedData = box.get('vehicle_$vehicleId', defaultValue: []);
      cachedData.add(record.toJson());
      await box.put('vehicle_$vehicleId', cachedData);

      return record;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to add service');
    }
  }

  Future<ServiceRecordModel> updateServiceRecord(int vehicleId, int recordId, Map<String, dynamic> data) async {
    final isOnline = _ref.read(isOnlineProvider);

    if (!isOnline) {
      debugPrint('🔧 OFFLINE MODE: Queuing service update');
      final updatedRecord = ServiceRecordModel(
        id: recordId,
        vehicleId: vehicleId,
        serviceType: data['service_type'] ?? 'General',
        serviceDate: data['service_date'] ?? DateTime.now().toIso8601String(),
        mileage: int.tryParse(data['mileage']?.toString() ?? '0') ?? 0,
        cost: double.tryParse(data['cost']?.toString() ?? '0.0') ?? 0.0,
        description: data['notes'] ?? data['description'] ?? '',
      );

      // Update local cache
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List cachedData = box.get('vehicle_$vehicleId', defaultValue: []);
      final index = cachedData.indexWhere((r) => Map<String, dynamic>.from(r as Map)['id'] == recordId);
      if (index != -1) {
        cachedData[index] = updatedRecord.toJson();
        await box.put('vehicle_$vehicleId', cachedData);
      }

      await _ref.read(syncServiceProvider.notifier).queueServiceAction('update', vehicleId, id: recordId, data: data);
      return updatedRecord;
    }

    try {
      final response = await _dio.put('/vehicles/$vehicleId/services/$recordId', data: data);
      final record = ServiceRecordModel.fromJson(response.data['data']);

      // Update local cache
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List cachedData = box.get('vehicle_$vehicleId', defaultValue: []);
      final index = cachedData.indexWhere((r) => Map<String, dynamic>.from(r as Map)['id'] == recordId);
      if (index != -1) {
        cachedData[index] = record.toJson();
        await box.put('vehicle_$vehicleId', cachedData);
      }

      return record;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to update service');
    }
  }

  Future<void> deleteServiceRecord(int vehicleId, int recordId) async {
    final isOnline = _ref.read(isOnlineProvider);

    if (!isOnline) {
      debugPrint('🔧 OFFLINE MODE: Queuing service deletion');
      
      // Remove from local cache
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List cachedData = box.get('vehicle_$vehicleId', defaultValue: []);
      cachedData.removeWhere((r) => Map<String, dynamic>.from(r as Map)['id'] == recordId);
      await box.put('vehicle_$vehicleId', cachedData);

      await _ref.read(syncServiceProvider.notifier).queueServiceAction('delete', vehicleId, id: recordId);
      return;
    }

    try {
      await _dio.delete('/vehicles/$vehicleId/services/$recordId');
      
      // Remove from local cache
      final box = await Hive.openBox(AppConstants.serviceBox);
      final List cachedData = box.get('vehicle_$vehicleId', defaultValue: []);
      cachedData.removeWhere((r) => Map<String, dynamic>.from(r as Map)['id'] == recordId);
      await box.put('vehicle_$vehicleId', cachedData);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to delete service');
    }
  }
}

@riverpod
ServiceRepository serviceRepository(ServiceRepositoryRef ref) {
  return ServiceRepository(ref.watch(dioProvider), ref);
}
