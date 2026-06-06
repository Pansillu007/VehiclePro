import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/json_utils.dart';

part 'vehicle_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
class VehicleModel with _$VehicleModel {
  const factory VehicleModel({
    required int id,
    required String make,
    required String model,
    required int year,
    required String licensePlate,
    String? color,
    required int mileage,
    String? imagePath,
    int? serviceRecordsCount,
  }) = _VehicleModel;

  static VehicleModel fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      id: JsonUtils.safeInt(json['id']),
      make: JsonUtils.safeString(json['make']),
      model: JsonUtils.safeString(json['model']),
      year: JsonUtils.safeInt(json['year']),
      licensePlate: JsonUtils.safeString(json['number_plate'] ?? json['license_plate'] ?? json['licensePlate']),
      color: json['color'] as String?,
      mileage: JsonUtils.safeInt(json['mileage']),
      imagePath: json['image_url'] as String? ?? json['image_path'] as String? ?? json['imagePath'] as String?,
      serviceRecordsCount: JsonUtils.safeInt(
        json['service_records_count'] ?? 
        json['services_count'] ?? 
        json['service_count'] ?? 
        json['total_services']
      ),
    );
  }
}

extension VehicleModelX on VehicleModel {
  Map<String, dynamic> toJson() => {
    'id': id,
    'make': make,
    'model': model,
    'year': year,
    'number_plate': licensePlate,
    'color': color,
    'mileage': mileage,
    'image_url': imagePath,
    'service_records_count': serviceRecordsCount,
  };
}

// Shims to satisfy stale generated code without requiring a build_runner run
dynamic _$$VehicleModelImplFromJson(Map<String, dynamic> json) => VehicleModel.fromJson(json);
Map<String, dynamic> _$$VehicleModelImplToJson(dynamic instance) => (instance as VehicleModel).toJson();
