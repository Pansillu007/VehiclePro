import 'dart:convert';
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
import '../models/vehicle_model.dart';

part 'vehicle_repository.g.dart';

class VehicleRepository {
  final Dio _dio;
  final Ref _ref;

  VehicleRepository(this._dio, this._ref);

  Future<List<VehicleModel>> getVehicles() async {
    final isOnline = _ref.read(isOnlineProvider);

    try {
      if (isOnline) {
        debugPrint('🚗 FETCHING VEHICLES FROM API');
        final response = await NetworkRetry.execute(() => _dio.get('/vehicles'));

        if (response.statusCode == 200) {
          final items = List<Map<String, dynamic>>.from(
            response.data['data']['items'],
          );

          final list = items.map((e) => VehicleModel.fromJson(e)).toList();

          final box = await Hive.openBox(AppConstants.vehicleBox);
          await box.clear();
          for (final item in items) {
            await box.add(item);
          }

          return list;
        }
      }
      throw Exception('Using offline cache');
    } catch (e) {
      debugPrint('ℹ️ VEHICLES: Using local storage ($e)');
      final box = await Hive.openBox(AppConstants.vehicleBox);
      if (box.isNotEmpty) {
        return box.values
            .map((e) => VehicleModel.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      }
      return [];
    }
  }

  Future<VehicleModel> addVehicle(Map<String, dynamic> data) async {
    final isOnline = _ref.read(isOnlineProvider);

    if (!isOnline) {
      debugPrint('🚗 OFFLINE MODE: Queuing vehicle for sync');
      // Create a dummy model for immediate UI update
      final offlineVehicle = VehicleModel(
        id: DateTime.now().millisecondsSinceEpoch,
        make: data['make'] ?? '',
        model: data['model'] ?? '',
        licensePlate: data['number_plate'] ?? data['licensePlate'] ?? '',
        year: int.tryParse(data['year'].toString()) ?? 2024,
        mileage: int.tryParse(data['mileage'].toString()) ?? 0,
        color: data['color'] ?? 'Black',
      );

      // Store locally
      final box = await Hive.openBox(AppConstants.vehicleBox);
      await box.add(offlineVehicle.toJson());

      // Queue for background sync
      await _ref.read(syncServiceProvider.notifier).queueVehicle(data);
      
      return offlineVehicle;
    }

    try {
      final payload = {
        'name': '${data['make']} ${data['model']}',
        'make': data['make'],
        'model': data['model'],
        'number_plate': data['number_plate'] ?? data['licensePlate'] ?? '',
        'fuel_type': 'Petrol',
        'year': data['year'],
        'mileage': data['mileage'],
        'color': data['color'],
      };

      final response = await _dio.post('/vehicles', data: payload);

      if (response.statusCode == 201 || response.statusCode == 200) {
        final vehicle = VehicleModel.fromJson(_extractVehicleJson(response.data));
        
        // Update cache
        final box = await Hive.openBox(AppConstants.vehicleBox);
        await box.add(vehicle.toJson());
        
        return vehicle;
      }
      throw Exception('Failed to add vehicle');
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to add vehicle');
    }
  }

  Future<VehicleModel> updateVehicle(int id, Map<String, dynamic> data) async {
    final isOnline = _ref.read(isOnlineProvider);

    if (!isOnline) {
      debugPrint('🚗 OFFLINE MODE: Queuing vehicle update');
      final updatedVehicle = VehicleModel(
        id: id,
        make: data['make'] ?? '',
        model: data['model'] ?? '',
        licensePlate: data['number_plate'] ?? data['licensePlate'] ?? '',
        year: int.tryParse(data['year'].toString()) ?? 2024,
        mileage: int.tryParse(data['mileage'].toString()) ?? 0,
        color: data['color'] ?? 'Black',
      );

      // Update local cache
      final box = await Hive.openBox(AppConstants.vehicleBox);
      final index = box.values.toList().indexWhere((v) => Map<String, dynamic>.from(v as Map)['id'] == id);
      if (index != -1) {
        await box.putAt(index, updatedVehicle.toJson());
      }

      await _ref.read(syncServiceProvider.notifier).queueVehicleAction('update', id: id, data: data);
      return updatedVehicle;
    }

    try {
      final payload = {
        'name': '${data['make']} ${data['model']}',
        'make': data['make'],
        'model': data['model'],
        'number_plate': data['number_plate'] ?? data['licensePlate'],
        'fuel_type': 'Petrol',
        'year': int.parse(data['year'].toString()),
        'mileage': int.parse(data['mileage'].toString()),
        'color': data['color'],
      };

      final response = await _dio.put('/vehicles/$id', data: payload);

      if (response.statusCode == 200) {
        final vehicle = VehicleModel.fromJson(_extractVehicleJson(response.data));
        
        // Update local cache
        final box = await Hive.openBox(AppConstants.vehicleBox);
        final index = box.values.toList().indexWhere((v) => Map<String, dynamic>.from(v as Map)['id'] == id);
        if (index != -1) {
          await box.putAt(index, vehicle.toJson());
        }

        return vehicle;
      }
      throw Exception('Failed to update vehicle');
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to update vehicle');
    }
  }

  Future<void> deleteVehicle(int id) async {
    final isOnline = _ref.read(isOnlineProvider);

    if (!isOnline) {
      debugPrint('🚗 OFFLINE MODE: Queuing vehicle deletion');
      
      // Remove from local cache
      final box = await Hive.openBox(AppConstants.vehicleBox);
      final index = box.values.toList().indexWhere((v) => Map<String, dynamic>.from(v as Map)['id'] == id);
      if (index != -1) {
        await box.deleteAt(index);
      }

      await _ref.read(syncServiceProvider.notifier).queueVehicleAction('delete', id: id);
      return;
    }

    try {
      final response = await _dio.delete('/vehicles/$id');
      if (response.statusCode == 200 || response.statusCode == 204) {
        // Remove from local cache
        final box = await Hive.openBox(AppConstants.vehicleBox);
        final index = box.values.toList().indexWhere((v) => Map<String, dynamic>.from(v as Map)['id'] == id);
        if (index != -1) {
          await box.deleteAt(index);
        }
      } else {
        throw Exception('Failed to delete vehicle');
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to delete vehicle');
    }
  }

  Map<String, dynamic> _extractVehicleJson(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['data'] is Map) return Map<String, dynamic>.from(data['data'] as Map);
      return data;
    }
    return {};
  }
}

@riverpod
VehicleRepository vehicleRepository(VehicleRepositoryRef ref) {
  return VehicleRepository(ref.watch(dioProvider), ref);
}
