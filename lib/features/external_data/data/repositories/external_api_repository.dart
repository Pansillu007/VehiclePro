import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/weather_model.dart';

part 'external_api_repository.g.dart';

class ExternalApiRepository {
  final Dio _dio;
  static const String _cacheKey = 'cached_weather_data';

  ExternalApiRepository(this._dio);

  /// Fetches weather data from Open-Meteo (External JSON Source)
  Future<WeatherModel> getDrivingWeather(Position position) async {
    try {
      final response = await _dio.get(
        'https://api.open-meteo.com/v1/forecast',
        queryParameters: {
          'latitude': position.latitude,
          'longitude': position.longitude,
          'current_weather': true,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data['current_weather'];
        final weather = WeatherModel(
          cityName: 'Your Location', // Simplified for demo
          temperature: (data['temperature'] as num).toDouble(),
          description: _mapWeatherCode(data['weathercode']),
          iconCode: data['weathercode'].toString(),
          windSpeed: (data['windspeed'] as num).toDouble(),
          humidity: 0, // Not provided in simple current_weather call
        );

        // PERSISTENCE (Offline JSON Fallback requirement)
        final box = Hive.box(AppConstants.statsBox);
        await box.put(_cacheKey, weather.toJson());

        return weather;
      }
      throw Exception('Failed to load external data');
    } catch (e) {
      // OFFLINE JSON FALLBACK logic
      final box = Hive.box(AppConstants.statsBox);
      final cached = box.get(_cacheKey);
      if (cached != null) {
        return WeatherModel.fromJson(Map<String, dynamic>.from(cached));
      }
      rethrow;
    }
  }

  String _mapWeatherCode(int code) {
    if (code == 0) return 'Clear sky';
    if (code <= 3) return 'Partly cloudy';
    if (code >= 51 && code <= 67) return 'Rainy';
    if (code >= 71 && code <= 77) return 'Snowy';
    if (code >= 95) return 'Thunderstorm';
    return 'Cloudy';
  }
}

@riverpod
ExternalApiRepository externalApiRepository(ExternalApiRepositoryRef ref) {
  return ExternalApiRepository(ref.watch(dioProvider));
}
