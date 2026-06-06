// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$serviceRecordsHash() => r'926e424d5af7145fe18533c7695ae0ddd2dfa58f';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$ServiceRecords
    extends BuildlessAutoDisposeAsyncNotifier<List<ServiceRecordModel>> {
  late final int vehicleId;

  FutureOr<List<ServiceRecordModel>> build(
    int vehicleId,
  );
}

/// See also [ServiceRecords].
@ProviderFor(ServiceRecords)
const serviceRecordsProvider = ServiceRecordsFamily();

/// See also [ServiceRecords].
class ServiceRecordsFamily
    extends Family<AsyncValue<List<ServiceRecordModel>>> {
  /// See also [ServiceRecords].
  const ServiceRecordsFamily();

  /// See also [ServiceRecords].
  ServiceRecordsProvider call(
    int vehicleId,
  ) {
    return ServiceRecordsProvider(
      vehicleId,
    );
  }

  @override
  ServiceRecordsProvider getProviderOverride(
    covariant ServiceRecordsProvider provider,
  ) {
    return call(
      provider.vehicleId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'serviceRecordsProvider';
}

/// See also [ServiceRecords].
class ServiceRecordsProvider extends AutoDisposeAsyncNotifierProviderImpl<
    ServiceRecords, List<ServiceRecordModel>> {
  /// See also [ServiceRecords].
  ServiceRecordsProvider(
    int vehicleId,
  ) : this._internal(
          () => ServiceRecords()..vehicleId = vehicleId,
          from: serviceRecordsProvider,
          name: r'serviceRecordsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$serviceRecordsHash,
          dependencies: ServiceRecordsFamily._dependencies,
          allTransitiveDependencies:
              ServiceRecordsFamily._allTransitiveDependencies,
          vehicleId: vehicleId,
        );

  ServiceRecordsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.vehicleId,
  }) : super.internal();

  final int vehicleId;

  @override
  FutureOr<List<ServiceRecordModel>> runNotifierBuild(
    covariant ServiceRecords notifier,
  ) {
    return notifier.build(
      vehicleId,
    );
  }

  @override
  Override overrideWith(ServiceRecords Function() create) {
    return ProviderOverride(
      origin: this,
      override: ServiceRecordsProvider._internal(
        () => create()..vehicleId = vehicleId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        vehicleId: vehicleId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<ServiceRecords,
      List<ServiceRecordModel>> createElement() {
    return _ServiceRecordsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ServiceRecordsProvider && other.vehicleId == vehicleId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, vehicleId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin ServiceRecordsRef
    on AutoDisposeAsyncNotifierProviderRef<List<ServiceRecordModel>> {
  /// The parameter `vehicleId` of this provider.
  int get vehicleId;
}

class _ServiceRecordsProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<ServiceRecords,
        List<ServiceRecordModel>> with ServiceRecordsRef {
  _ServiceRecordsProviderElement(super.provider);

  @override
  int get vehicleId => (origin as ServiceRecordsProvider).vehicleId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
