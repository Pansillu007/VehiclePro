import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/service_model.dart';
import '../data/repositories/service_repository.dart';

part 'service_provider.g.dart';

@riverpod
class ServiceRecords extends _$ServiceRecords {
  @override
  Future<List<ServiceRecordModel>> build(
      int vehicleId,
      ) async {
    final services = await ref
        .read(serviceRepositoryProvider)
        .getServiceRecords(vehicleId);

    return services;
  }

  Future<void> refreshServices(
      int vehicleId,
      ) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      return await ref
          .read(serviceRepositoryProvider)
          .getServiceRecords(vehicleId);
    });
  }

  Future<void> addServiceRecord(
      int vehicleId,
      Map<String, dynamic> data,
      ) async {
    await ref
        .read(serviceRepositoryProvider)
        .addServiceRecord(vehicleId, data);

    await refreshServices(vehicleId);
  }
}