import 'package:freezed_annotation/freezed_annotation.dart';


part 'service_model.freezed.dart';
part 'service_model.g.dart';

@freezed
class ServiceRecordModel with _$ServiceRecordModel {
  const factory ServiceRecordModel({
    required int id,
    @JsonKey(name: 'vehicle_id') required int vehicleId,
    @JsonKey(name: 'service_date') required String serviceDate,
    @JsonKey(name: 'service_type') required String serviceType,
    required String description,
    required double cost,
    required int mileage,
    @JsonKey(name: 'next_service_date') String? nextServiceDate,
    @JsonKey(name: 'next_service_mileage') int? nextServiceMileage,
  }) = _ServiceRecordModel;

  factory ServiceRecordModel.fromJson(
      Map<String, dynamic> json,
      ) => _$ServiceRecordModelFromJson(json);
}
