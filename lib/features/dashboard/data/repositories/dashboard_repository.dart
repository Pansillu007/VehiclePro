import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/json_utils.dart';
import '../models/dashboard_model.dart';

part 'dashboard_repository.g.dart';

class DashboardRepository {
  final Dio _dio;

  DashboardRepository(this._dio);

  Future<DashboardStatsModel> getStats() async {
    try {
      debugPrint('📊 FETCHING DASHBOARD STATS');
      final response = await _dio.get('/dashboard');
      debugPrint('📊 DASHBOARD RESPONSE: ${response.statusCode}');

      if (response.statusCode == 200) {
        final json = _extractStatsJson(response.data);
        debugPrint('📊 FULL RESPONSE:');
        debugPrint(response.data.toString());
        final stats = DashboardStatsModel.fromJson(json);

        final box = await Hive.openBox(AppConstants.statsBox);
        await box.put('current_stats', json);
        debugPrint('💾 Dashboard stats cached');

        return stats;
      }
      throw Exception('Failed to load dashboard data');
    } on DioException catch (e, stackTrace) {
      debugPrint('❌ Dashboard Dio error: $e');
      debugPrint('❌ Stack trace: $stackTrace');

      final box = await Hive.openBox(AppConstants.statsBox);
      final cachedData = box.get('current_stats');
      if (cachedData != null) {
        debugPrint('📦 Using cached dashboard stats');
        return DashboardStatsModel.fromJson(
          Map<String, dynamic>.from(cachedData as Map),
        );
      }
      throw Exception(e.message ?? 'Network error');
    } catch (e, stackTrace) {
      debugPrint('❌ Dashboard error: $e');
      debugPrint('❌ Stack trace: $stackTrace');
      rethrow;
    }
  }

  Map<String, dynamic> _extractStatsJson(dynamic data) {
    if (data is Map<String, dynamic>) {
      if (data['data'] is Map) {
        return Map<String, dynamic>.from(data['data'] as Map);
      }
      return data;
    }
    return {};
  }
}

@riverpod
DashboardRepository dashboardRepository(DashboardRepositoryRef ref) {
  return DashboardRepository(ref.watch(dioProvider));
}
