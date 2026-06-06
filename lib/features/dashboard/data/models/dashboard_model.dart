import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/json_utils.dart';

part 'dashboard_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
class DashboardStatsModel with _$DashboardStatsModel {
  const factory DashboardStatsModel({
    required int totalVehicles,
    required int totalServiceRecords,
    required int pendingReminders,
    required double maintenanceCost,
  }) = _DashboardStatsModel;

  static DashboardStatsModel fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      totalVehicles: JsonUtils.safeInt(json['totalVehicles'] ?? json['total_vehicles'] ?? json['vehicles_count']),
      totalServiceRecords: JsonUtils.safeInt(json['totalServiceRecords'] ?? json['total_service_records'] ?? json['total_services'] ?? json['services_count']),
      pendingReminders: JsonUtils.safeInt(json['pendingReminders'] ?? json['pending_reminders'] ?? json['reminders_count']),
      maintenanceCost: JsonUtils.safeDouble(json['maintenanceCost'] ?? json['maintenance_cost'] ?? json['total_cost']),
    );
  }
}

extension DashboardStatsModelX on DashboardStatsModel {
  Map<String, dynamic> toJson() => {
    'total_vehicles': totalVehicles,
    'total_service_records': totalServiceRecords,
    'pending_reminders': pendingReminders,
    'maintenance_cost': maintenanceCost,
  };
}

// Shims to satisfy stale generated code without requiring a build_runner run
dynamic _$$DashboardStatsModelImplFromJson(Map<String, dynamic> json) => DashboardStatsModel.fromJson(json);
Map<String, dynamic> _$$DashboardStatsModelImplToJson(dynamic instance) => (instance as DashboardStatsModel).toJson();
