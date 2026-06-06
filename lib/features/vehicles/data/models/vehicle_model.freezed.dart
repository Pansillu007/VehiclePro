// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehicle_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$VehicleModel {
  int get id => throw _privateConstructorUsedError;
  String get make => throw _privateConstructorUsedError;
  String get model => throw _privateConstructorUsedError;
  int get year => throw _privateConstructorUsedError;
  String get licensePlate => throw _privateConstructorUsedError;
  String? get color => throw _privateConstructorUsedError;
  int get mileage => throw _privateConstructorUsedError;
  String? get imagePath => throw _privateConstructorUsedError;
  int? get serviceRecordsCount => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $VehicleModelCopyWith<VehicleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VehicleModelCopyWith<$Res> {
  factory $VehicleModelCopyWith(
          VehicleModel value, $Res Function(VehicleModel) then) =
      _$VehicleModelCopyWithImpl<$Res, VehicleModel>;
  @useResult
  $Res call(
      {int id,
      String make,
      String model,
      int year,
      String licensePlate,
      String? color,
      int mileage,
      String? imagePath,
      int? serviceRecordsCount});
}

/// @nodoc
class _$VehicleModelCopyWithImpl<$Res, $Val extends VehicleModel>
    implements $VehicleModelCopyWith<$Res> {
  _$VehicleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? make = null,
    Object? model = null,
    Object? year = null,
    Object? licensePlate = null,
    Object? color = freezed,
    Object? mileage = null,
    Object? imagePath = freezed,
    Object? serviceRecordsCount = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      make: null == make
          ? _value.make
          : make // ignore: cast_nullable_to_non_nullable
              as String,
      model: null == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as String,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      licensePlate: null == licensePlate
          ? _value.licensePlate
          : licensePlate // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      mileage: null == mileage
          ? _value.mileage
          : mileage // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: freezed == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceRecordsCount: freezed == serviceRecordsCount
          ? _value.serviceRecordsCount
          : serviceRecordsCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VehicleModelImplCopyWith<$Res>
    implements $VehicleModelCopyWith<$Res> {
  factory _$$VehicleModelImplCopyWith(
          _$VehicleModelImpl value, $Res Function(_$VehicleModelImpl) then) =
      __$$VehicleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String make,
      String model,
      int year,
      String licensePlate,
      String? color,
      int mileage,
      String? imagePath,
      int? serviceRecordsCount});
}

/// @nodoc
class __$$VehicleModelImplCopyWithImpl<$Res>
    extends _$VehicleModelCopyWithImpl<$Res, _$VehicleModelImpl>
    implements _$$VehicleModelImplCopyWith<$Res> {
  __$$VehicleModelImplCopyWithImpl(
      _$VehicleModelImpl _value, $Res Function(_$VehicleModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? make = null,
    Object? model = null,
    Object? year = null,
    Object? licensePlate = null,
    Object? color = freezed,
    Object? mileage = null,
    Object? imagePath = freezed,
    Object? serviceRecordsCount = freezed,
  }) {
    return _then(_$VehicleModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      make: null == make
          ? _value.make
          : make // ignore: cast_nullable_to_non_nullable
              as String,
      model: null == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as String,
      year: null == year
          ? _value.year
          : year // ignore: cast_nullable_to_non_nullable
              as int,
      licensePlate: null == licensePlate
          ? _value.licensePlate
          : licensePlate // ignore: cast_nullable_to_non_nullable
              as String,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
      mileage: null == mileage
          ? _value.mileage
          : mileage // ignore: cast_nullable_to_non_nullable
              as int,
      imagePath: freezed == imagePath
          ? _value.imagePath
          : imagePath // ignore: cast_nullable_to_non_nullable
              as String?,
      serviceRecordsCount: freezed == serviceRecordsCount
          ? _value.serviceRecordsCount
          : serviceRecordsCount // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$VehicleModelImpl implements _VehicleModel {
  const _$VehicleModelImpl(
      {required this.id,
      required this.make,
      required this.model,
      required this.year,
      required this.licensePlate,
      this.color,
      required this.mileage,
      this.imagePath,
      this.serviceRecordsCount});

  @override
  final int id;
  @override
  final String make;
  @override
  final String model;
  @override
  final int year;
  @override
  final String licensePlate;
  @override
  final String? color;
  @override
  final int mileage;
  @override
  final String? imagePath;
  @override
  final int? serviceRecordsCount;

  @override
  String toString() {
    return 'VehicleModel(id: $id, make: $make, model: $model, year: $year, licensePlate: $licensePlate, color: $color, mileage: $mileage, imagePath: $imagePath, serviceRecordsCount: $serviceRecordsCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VehicleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.make, make) || other.make == make) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.licensePlate, licensePlate) ||
                other.licensePlate == licensePlate) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.mileage, mileage) || other.mileage == mileage) &&
            (identical(other.imagePath, imagePath) ||
                other.imagePath == imagePath) &&
            (identical(other.serviceRecordsCount, serviceRecordsCount) ||
                other.serviceRecordsCount == serviceRecordsCount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, make, model, year,
      licensePlate, color, mileage, imagePath, serviceRecordsCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$VehicleModelImplCopyWith<_$VehicleModelImpl> get copyWith =>
      __$$VehicleModelImplCopyWithImpl<_$VehicleModelImpl>(this, _$identity);
}

abstract class _VehicleModel implements VehicleModel {
  const factory _VehicleModel(
      {required final int id,
      required final String make,
      required final String model,
      required final int year,
      required final String licensePlate,
      final String? color,
      required final int mileage,
      final String? imagePath,
      final int? serviceRecordsCount}) = _$VehicleModelImpl;

  @override
  int get id;
  @override
  String get make;
  @override
  String get model;
  @override
  int get year;
  @override
  String get licensePlate;
  @override
  String? get color;
  @override
  int get mileage;
  @override
  String? get imagePath;
  @override
  int? get serviceRecordsCount;
  @override
  @JsonKey(ignore: true)
  _$$VehicleModelImplCopyWith<_$VehicleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
