// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DashboardStatsModel {
  int get totalVehicles => throw _privateConstructorUsedError;
  int get totalServiceRecords => throw _privateConstructorUsedError;
  int get pendingReminders => throw _privateConstructorUsedError;
  double get maintenanceCost => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DashboardStatsModelCopyWith<DashboardStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardStatsModelCopyWith<$Res> {
  factory $DashboardStatsModelCopyWith(
          DashboardStatsModel value, $Res Function(DashboardStatsModel) then) =
      _$DashboardStatsModelCopyWithImpl<$Res, DashboardStatsModel>;
  @useResult
  $Res call(
      {int totalVehicles,
      int totalServiceRecords,
      int pendingReminders,
      double maintenanceCost});
}

/// @nodoc
class _$DashboardStatsModelCopyWithImpl<$Res, $Val extends DashboardStatsModel>
    implements $DashboardStatsModelCopyWith<$Res> {
  _$DashboardStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalVehicles = null,
    Object? totalServiceRecords = null,
    Object? pendingReminders = null,
    Object? maintenanceCost = null,
  }) {
    return _then(_value.copyWith(
      totalVehicles: null == totalVehicles
          ? _value.totalVehicles
          : totalVehicles // ignore: cast_nullable_to_non_nullable
              as int,
      totalServiceRecords: null == totalServiceRecords
          ? _value.totalServiceRecords
          : totalServiceRecords // ignore: cast_nullable_to_non_nullable
              as int,
      pendingReminders: null == pendingReminders
          ? _value.pendingReminders
          : pendingReminders // ignore: cast_nullable_to_non_nullable
              as int,
      maintenanceCost: null == maintenanceCost
          ? _value.maintenanceCost
          : maintenanceCost // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardStatsModelImplCopyWith<$Res>
    implements $DashboardStatsModelCopyWith<$Res> {
  factory _$$DashboardStatsModelImplCopyWith(_$DashboardStatsModelImpl value,
          $Res Function(_$DashboardStatsModelImpl) then) =
      __$$DashboardStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalVehicles,
      int totalServiceRecords,
      int pendingReminders,
      double maintenanceCost});
}

/// @nodoc
class __$$DashboardStatsModelImplCopyWithImpl<$Res>
    extends _$DashboardStatsModelCopyWithImpl<$Res, _$DashboardStatsModelImpl>
    implements _$$DashboardStatsModelImplCopyWith<$Res> {
  __$$DashboardStatsModelImplCopyWithImpl(_$DashboardStatsModelImpl _value,
      $Res Function(_$DashboardStatsModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalVehicles = null,
    Object? totalServiceRecords = null,
    Object? pendingReminders = null,
    Object? maintenanceCost = null,
  }) {
    return _then(_$DashboardStatsModelImpl(
      totalVehicles: null == totalVehicles
          ? _value.totalVehicles
          : totalVehicles // ignore: cast_nullable_to_non_nullable
              as int,
      totalServiceRecords: null == totalServiceRecords
          ? _value.totalServiceRecords
          : totalServiceRecords // ignore: cast_nullable_to_non_nullable
              as int,
      pendingReminders: null == pendingReminders
          ? _value.pendingReminders
          : pendingReminders // ignore: cast_nullable_to_non_nullable
              as int,
      maintenanceCost: null == maintenanceCost
          ? _value.maintenanceCost
          : maintenanceCost // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$DashboardStatsModelImpl implements _DashboardStatsModel {
  const _$DashboardStatsModelImpl(
      {required this.totalVehicles,
      required this.totalServiceRecords,
      required this.pendingReminders,
      required this.maintenanceCost});

  @override
  final int totalVehicles;
  @override
  final int totalServiceRecords;
  @override
  final int pendingReminders;
  @override
  final double maintenanceCost;

  @override
  String toString() {
    return 'DashboardStatsModel(totalVehicles: $totalVehicles, totalServiceRecords: $totalServiceRecords, pendingReminders: $pendingReminders, maintenanceCost: $maintenanceCost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardStatsModelImpl &&
            (identical(other.totalVehicles, totalVehicles) ||
                other.totalVehicles == totalVehicles) &&
            (identical(other.totalServiceRecords, totalServiceRecords) ||
                other.totalServiceRecords == totalServiceRecords) &&
            (identical(other.pendingReminders, pendingReminders) ||
                other.pendingReminders == pendingReminders) &&
            (identical(other.maintenanceCost, maintenanceCost) ||
                other.maintenanceCost == maintenanceCost));
  }

  @override
  int get hashCode => Object.hash(runtimeType, totalVehicles,
      totalServiceRecords, pendingReminders, maintenanceCost);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardStatsModelImplCopyWith<_$DashboardStatsModelImpl> get copyWith =>
      __$$DashboardStatsModelImplCopyWithImpl<_$DashboardStatsModelImpl>(
          this, _$identity);
}

abstract class _DashboardStatsModel implements DashboardStatsModel {
  const factory _DashboardStatsModel(
      {required final int totalVehicles,
      required final int totalServiceRecords,
      required final int pendingReminders,
      required final double maintenanceCost}) = _$DashboardStatsModelImpl;

  @override
  int get totalVehicles;
  @override
  int get totalServiceRecords;
  @override
  int get pendingReminders;
  @override
  double get maintenanceCost;
  @override
  @JsonKey(ignore: true)
  _$$DashboardStatsModelImplCopyWith<_$DashboardStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
