// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ServiceRecordModel _$ServiceRecordModelFromJson(Map<String, dynamic> json) {
  return _ServiceRecordModel.fromJson(json);
}

/// @nodoc
mixin _$ServiceRecordModel {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'vehicle_id')
  int get vehicleId => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_date')
  String get serviceDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'service_type')
  String get serviceType => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  double get cost => throw _privateConstructorUsedError;
  int get mileage => throw _privateConstructorUsedError;
  @JsonKey(name: 'next_service_date')
  String? get nextServiceDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'next_service_mileage')
  int? get nextServiceMileage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ServiceRecordModelCopyWith<ServiceRecordModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceRecordModelCopyWith<$Res> {
  factory $ServiceRecordModelCopyWith(
          ServiceRecordModel value, $Res Function(ServiceRecordModel) then) =
      _$ServiceRecordModelCopyWithImpl<$Res, ServiceRecordModel>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'vehicle_id') int vehicleId,
      @JsonKey(name: 'service_date') String serviceDate,
      @JsonKey(name: 'service_type') String serviceType,
      String description,
      double cost,
      int mileage,
      @JsonKey(name: 'next_service_date') String? nextServiceDate,
      @JsonKey(name: 'next_service_mileage') int? nextServiceMileage});
}

/// @nodoc
class _$ServiceRecordModelCopyWithImpl<$Res, $Val extends ServiceRecordModel>
    implements $ServiceRecordModelCopyWith<$Res> {
  _$ServiceRecordModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? serviceDate = null,
    Object? serviceType = null,
    Object? description = null,
    Object? cost = null,
    Object? mileage = null,
    Object? nextServiceDate = freezed,
    Object? nextServiceMileage = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      vehicleId: null == vehicleId
          ? _value.vehicleId
          : vehicleId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceDate: null == serviceDate
          ? _value.serviceDate
          : serviceDate // ignore: cast_nullable_to_non_nullable
              as String,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      cost: null == cost
          ? _value.cost
          : cost // ignore: cast_nullable_to_non_nullable
              as double,
      mileage: null == mileage
          ? _value.mileage
          : mileage // ignore: cast_nullable_to_non_nullable
              as int,
      nextServiceDate: freezed == nextServiceDate
          ? _value.nextServiceDate
          : nextServiceDate // ignore: cast_nullable_to_non_nullable
              as String?,
      nextServiceMileage: freezed == nextServiceMileage
          ? _value.nextServiceMileage
          : nextServiceMileage // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ServiceRecordModelImplCopyWith<$Res>
    implements $ServiceRecordModelCopyWith<$Res> {
  factory _$$ServiceRecordModelImplCopyWith(_$ServiceRecordModelImpl value,
          $Res Function(_$ServiceRecordModelImpl) then) =
      __$$ServiceRecordModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'vehicle_id') int vehicleId,
      @JsonKey(name: 'service_date') String serviceDate,
      @JsonKey(name: 'service_type') String serviceType,
      String description,
      double cost,
      int mileage,
      @JsonKey(name: 'next_service_date') String? nextServiceDate,
      @JsonKey(name: 'next_service_mileage') int? nextServiceMileage});
}

/// @nodoc
class __$$ServiceRecordModelImplCopyWithImpl<$Res>
    extends _$ServiceRecordModelCopyWithImpl<$Res, _$ServiceRecordModelImpl>
    implements _$$ServiceRecordModelImplCopyWith<$Res> {
  __$$ServiceRecordModelImplCopyWithImpl(_$ServiceRecordModelImpl _value,
      $Res Function(_$ServiceRecordModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? vehicleId = null,
    Object? serviceDate = null,
    Object? serviceType = null,
    Object? description = null,
    Object? cost = null,
    Object? mileage = null,
    Object? nextServiceDate = freezed,
    Object? nextServiceMileage = freezed,
  }) {
    return _then(_$ServiceRecordModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      vehicleId: null == vehicleId
          ? _value.vehicleId
          : vehicleId // ignore: cast_nullable_to_non_nullable
              as int,
      serviceDate: null == serviceDate
          ? _value.serviceDate
          : serviceDate // ignore: cast_nullable_to_non_nullable
              as String,
      serviceType: null == serviceType
          ? _value.serviceType
          : serviceType // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      cost: null == cost
          ? _value.cost
          : cost // ignore: cast_nullable_to_non_nullable
              as double,
      mileage: null == mileage
          ? _value.mileage
          : mileage // ignore: cast_nullable_to_non_nullable
              as int,
      nextServiceDate: freezed == nextServiceDate
          ? _value.nextServiceDate
          : nextServiceDate // ignore: cast_nullable_to_non_nullable
              as String?,
      nextServiceMileage: freezed == nextServiceMileage
          ? _value.nextServiceMileage
          : nextServiceMileage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ServiceRecordModelImpl implements _ServiceRecordModel {
  const _$ServiceRecordModelImpl(
      {required this.id,
      @JsonKey(name: 'vehicle_id') required this.vehicleId,
      @JsonKey(name: 'service_date') required this.serviceDate,
      @JsonKey(name: 'service_type') required this.serviceType,
      required this.description,
      required this.cost,
      required this.mileage,
      @JsonKey(name: 'next_service_date') this.nextServiceDate,
      @JsonKey(name: 'next_service_mileage') this.nextServiceMileage});

  factory _$ServiceRecordModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ServiceRecordModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'vehicle_id')
  final int vehicleId;
  @override
  @JsonKey(name: 'service_date')
  final String serviceDate;
  @override
  @JsonKey(name: 'service_type')
  final String serviceType;
  @override
  final String description;
  @override
  final double cost;
  @override
  final int mileage;
  @override
  @JsonKey(name: 'next_service_date')
  final String? nextServiceDate;
  @override
  @JsonKey(name: 'next_service_mileage')
  final int? nextServiceMileage;

  @override
  String toString() {
    return 'ServiceRecordModel(id: $id, vehicleId: $vehicleId, serviceDate: $serviceDate, serviceType: $serviceType, description: $description, cost: $cost, mileage: $mileage, nextServiceDate: $nextServiceDate, nextServiceMileage: $nextServiceMileage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceRecordModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.vehicleId, vehicleId) ||
                other.vehicleId == vehicleId) &&
            (identical(other.serviceDate, serviceDate) ||
                other.serviceDate == serviceDate) &&
            (identical(other.serviceType, serviceType) ||
                other.serviceType == serviceType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.mileage, mileage) || other.mileage == mileage) &&
            (identical(other.nextServiceDate, nextServiceDate) ||
                other.nextServiceDate == nextServiceDate) &&
            (identical(other.nextServiceMileage, nextServiceMileage) ||
                other.nextServiceMileage == nextServiceMileage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      vehicleId,
      serviceDate,
      serviceType,
      description,
      cost,
      mileage,
      nextServiceDate,
      nextServiceMileage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceRecordModelImplCopyWith<_$ServiceRecordModelImpl> get copyWith =>
      __$$ServiceRecordModelImplCopyWithImpl<_$ServiceRecordModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ServiceRecordModelImplToJson(
      this,
    );
  }
}

abstract class _ServiceRecordModel implements ServiceRecordModel {
  const factory _ServiceRecordModel(
      {required final int id,
      @JsonKey(name: 'vehicle_id') required final int vehicleId,
      @JsonKey(name: 'service_date') required final String serviceDate,
      @JsonKey(name: 'service_type') required final String serviceType,
      required final String description,
      required final double cost,
      required final int mileage,
      @JsonKey(name: 'next_service_date') final String? nextServiceDate,
      @JsonKey(name: 'next_service_mileage')
      final int? nextServiceMileage}) = _$ServiceRecordModelImpl;

  factory _ServiceRecordModel.fromJson(Map<String, dynamic> json) =
      _$ServiceRecordModelImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'vehicle_id')
  int get vehicleId;
  @override
  @JsonKey(name: 'service_date')
  String get serviceDate;
  @override
  @JsonKey(name: 'service_type')
  String get serviceType;
  @override
  String get description;
  @override
  double get cost;
  @override
  int get mileage;
  @override
  @JsonKey(name: 'next_service_date')
  String? get nextServiceDate;
  @override
  @JsonKey(name: 'next_service_mileage')
  int? get nextServiceMileage;
  @override
  @JsonKey(ignore: true)
  _$$ServiceRecordModelImplCopyWith<_$ServiceRecordModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
