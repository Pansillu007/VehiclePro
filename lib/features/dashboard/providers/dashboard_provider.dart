import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/dashboard_model.dart';
import '../data/repositories/dashboard_repository.dart';
import 'package:vehicle_service_app/core/services/garage_service.dart';
import 'package:vehicle_service_app/core/services/device_service.dart';

import 'package:vehicle_service_app/core/services/fuel_service.dart';

part 'dashboard_provider.g.dart';

@riverpod
Future<DashboardStatsModel> dashboardStats(
    DashboardStatsRef ref,
    ) async {
  return ref.watch(
    dashboardRepositoryProvider,
  ).getStats();
}

@riverpod
Future<List<ServiceCenter>> nearbyServiceCenters(
    NearbyServiceCentersRef ref,
    ) async {
  // Wait for location to be available (handles permissions automatically)
  await ref.watch(locationServiceProvider.future);

  final garages = await GarageService.getNearbyGarages();

  return garages.map((g) {
    return ServiceCenter(
      name: g.name,
      distance: g.distance,
      address: g.address,
      lat: g.lat,
      lon: g.lon,
    );
  }).toList();
}

@riverpod
Future<List<FuelStation>> nearbyFuelStations(
    NearbyFuelStationsRef ref,
    ) async {
  await ref.watch(locationServiceProvider.future);
  return FuelService.getNearbyFuelStations();
}

class ServiceCenter {
  final String name;
  final double distance;
  final String address;
  final double lat;
  final double lon;

  ServiceCenter({
    required this.name,
    required this.distance,
    required this.address,
    required this.lat,
    required this.lon,
  });
}
