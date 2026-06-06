// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceRecordModelImpl _$$ServiceRecordModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ServiceRecordModelImpl(
      id: (json['id'] as num).toInt(),
      vehicleId: (json['vehicle_id'] as num).toInt(),
      serviceDate: json['service_date'] as String,
      serviceType: json['service_type'] as String,
      description: json['description'] as String,
      cost: (json['cost'] as num).toDouble(),
      mileage: (json['mileage'] as num).toInt(),
      nextServiceDate: json['next_service_date'] as String?,
      nextServiceMileage: (json['next_service_mileage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ServiceRecordModelImplToJson(
        _$ServiceRecordModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicle_id': instance.vehicleId,
      'service_date': instance.serviceDate,
      'service_type': instance.serviceType,
      'description': instance.description,
      'cost': instance.cost,
      'mileage': instance.mileage,
      'next_service_date': instance.nextServiceDate,
      'next_service_mileage': instance.nextServiceMileage,
    };
