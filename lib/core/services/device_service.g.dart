// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentAddressHash() => r'faf57d8c59e8a96a5824757733b5a0215721deba';

/// See also [currentAddress].
@ProviderFor(currentAddress)
final currentAddressProvider = AutoDisposeFutureProvider<String>.internal(
  currentAddress,
  name: r'currentAddressProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentAddressHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentAddressRef = AutoDisposeFutureProviderRef<String>;
String _$locationServiceHash() => r'511d91e0bc1cd4966c4c7cbd078da2bc1cf302fb';

/// See also [LocationService].
@ProviderFor(LocationService)
final locationServiceProvider =
    AutoDisposeAsyncNotifierProvider<LocationService, Position>.internal(
  LocationService.new,
  name: r'locationServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$locationServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$LocationService = AutoDisposeAsyncNotifier<Position>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
