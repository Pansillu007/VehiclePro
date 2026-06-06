import 'dart:async';
import 'dart:math';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sensor_service.g.dart';

class SensorData {
  final double x;
  final double y;
  final double z;
  final String status;
  final DateTime timestamp;

  SensorData({
    required this.x,
    required this.y,
    required this.z,
    required this.status,
    required this.timestamp,
  });
}

@riverpod
Stream<SensorData> accelerometer(AccelerometerRef ref) {
  return accelerometerEventStream().map((event) {
    // Net acceleration (including gravity)
    double acceleration = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);
    
    // Subtract approximate gravity (9.81) to get the user-induced acceleration
    double userAcceleration = (acceleration - 9.81).abs();
    
    String status;
    if (userAcceleration > 5.0) {
      status = "Extreme Movement!";
    } else if (userAcceleration > 3.0) {
      status = "Harsh Movement Detected";
    } else {
      status = "Safe Driving";
    }
    
    return SensorData(
      x: event.x,
      y: event.y,
      z: event.z,
      status: status,
      timestamp: DateTime.now(),
    );
  });
}

@riverpod
Stream<SensorData> gyroscope(GyroscopeRef ref) {
  return gyroscopeEventStream().map((event) {
    // Detect tilt/orientation
    // If rotation rate is low, it's mounted correctly.
    // This is a simplified check.
    String status = (event.x.abs() > 0.5 || event.y.abs() > 0.5) ? "Device Tilt Detected" : "Mounted Correctly";
    
    return SensorData(
      x: event.x,
      y: event.y,
      z: event.z,
      status: status,
      timestamp: DateTime.now(),
    );
  });
}
