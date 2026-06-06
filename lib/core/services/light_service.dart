import 'package:flutter/foundation.dart';
import 'package:light_sensor/light_sensor.dart' as sensor;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

/// Notifier to manage the master switch for the light sensor feature with persistence
class SensorEnabledNotifier extends Notifier<bool> {
  late Box _box;

  @override
  bool build() {
    _box = Hive.box(AppConstants.settingsBox);
    return _box.get(AppConstants.sensorEnabledKey, defaultValue: true);
  }

  void toggle(bool value) {
    state = value;
    _box.put(AppConstants.sensorEnabledKey, value);
  }
}

final sensorEnabledProvider = NotifierProvider<SensorEnabledNotifier, bool>(() {
  return SensorEnabledNotifier();
});

/// Provides the raw stream of light sensor values
final lightSensorLuxProvider = StreamProvider<int>((ref) {
  final isEnabled = ref.watch(sensorEnabledProvider);
  if (!isEnabled) return const Stream.empty();
  
  // Only supported on Android. Graceful fallback for other platforms.
  if (defaultTargetPlatform != TargetPlatform.android) {
    return const Stream.empty();
  }
  
  return sensor.LightSensor.luxStream();
});
