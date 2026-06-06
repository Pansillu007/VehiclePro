import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/vehicle_model.dart';
import '../data/repositories/vehicle_repository.dart';

part 'vehicle_provider.g.dart';

@riverpod
class Vehicles extends _$Vehicles {
  @override
  Future<List<VehicleModel>> build() async {
    return await ref
        .read(vehicleRepositoryProvider)
        .getVehicles();
  }

  Future<void> refreshVehicles() async {
    ref.invalidateSelf();
  }

  Future<void> addVehicle(
      Map<String, dynamic> data,
      ) async {
    await ref
        .read(vehicleRepositoryProvider)
        .addVehicle(data);

    ref.invalidateSelf();
  }

  Future<void> deleteVehicle(int id) async {
    await ref
        .read(vehicleRepositoryProvider)
        .deleteVehicle(id);

    ref.invalidateSelf();
  }
}