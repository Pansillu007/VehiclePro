import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_model.freezed.dart';
part 'weather_model.g.dart';

@freezed
class WeatherModel with _$WeatherModel {
  const WeatherModel._();

  const factory WeatherModel({
    required String cityName,
    required double temperature,
    required String description,
    required String iconCode,
    required double windSpeed,
    required int humidity,
  }) = _WeatherModel;

  factory WeatherModel.fromJson(Map<String, dynamic> json) => _$WeatherModelFromJson(json);

  String get drivingAdvice {
    if (description.contains('rain') || description.contains('storm')) {
      return '⚠️ Wet roads ahead. Ensure your wipers are functional and maintain distance.';
    }
    if (temperature > 30) {
      return '☀️ High temperature. Check your engine coolant and tire pressure.';
    }
    if (temperature < 5) {
      return '❄️ Cold weather. Allow engine to warm up and check for icy roads.';
    }
    return '🚗 Optimal conditions. Safe driving!';
  }
}
