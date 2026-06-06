// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sensor_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$accelerometerHash() => r'4905e79494b1ae4d24c4b3c6b9df2a8434bb4407';

/// See also [accelerometer].
@ProviderFor(accelerometer)
final accelerometerProvider = AutoDisposeStreamProvider<SensorData>.internal(
  accelerometer,
  name: r'accelerometerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$accelerometerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AccelerometerRef = AutoDisposeStreamProviderRef<SensorData>;
String _$gyroscopeHash() => r'b8966eaed8bc88f0d26a988bd8eebabd800cd595';

/// See also [gyroscope].
@ProviderFor(gyroscope)
final gyroscopeProvider = AutoDisposeStreamProvider<SensorData>.internal(
  gyroscope,
  name: r'gyroscopeProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$gyroscopeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GyroscopeRef = AutoDisposeStreamProviderRef<SensorData>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
