import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/models/weather_model.dart';
import '../data/repositories/external_api_repository.dart';
import 'package:vehicle_service_app/core/services/device_service.dart';

part 'external_provider.g.dart';

@riverpod
Future<WeatherModel> drivingWeather(DrivingWeatherRef ref) async {
  // Uses Geolocation (Category 5)
  final locationAsync = await ref.watch(locationServiceProvider.future);
  
  if (locationAsync == null) {
     throw Exception('Location permissions required for local driving advice.');
  }

  return ref.watch(externalApiRepositoryProvider).getDrivingWeather(locationAsync);
}
