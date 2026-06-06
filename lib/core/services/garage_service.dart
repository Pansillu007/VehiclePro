import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';

class Garage {
  final String name;
  final String address;
  final double lat;
  final double lon;
  final double distance;

  Garage({
    required this.name,
    required this.address,
    required this.lat,
    required this.lon,
    required this.distance,
  });
}

class GarageService {
  static Future<List<Garage>> getNearbyGarages() async {
    debugPrint('📍 GarageService: Starting search...');
    
    // 1. Get current position with timeout
    Position? position;
    try {
      position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      debugPrint('📍 GarageService: Error getting position: $e');
      // Try last known position if current fails
      position = await Geolocator.getLastKnownPosition();
    }

    if (position == null) {
      debugPrint('📍 GarageService: Could not determine location.');
      throw Exception('Could not determine location. Please enable GPS.');
    }

    debugPrint('📍 GarageService: Current position: ${position.latitude}, ${position.longitude}');

    // 2. Try Google Maps API if key is valid
    if (AppConstants.googleMapsApiKey != 'YOUR_GOOGLE_MAPS_API_KEY_HERE' && 
        AppConstants.googleMapsApiKey.isNotEmpty) {
      try {
        debugPrint('📍 GarageService: Trying Google Maps API...');
        final url = 'https://maps.googleapis.com/maps/api/place/nearbysearch/json?'
            'location=${position.latitude},${position.longitude}'
            '&radius=5000'
            '&type=car_repair'
            '&key=${AppConstants.googleMapsApiKey}';

        final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          if (data['status'] == 'OK') {
            final results = data['results'] as List;
            debugPrint('📍 GarageService: Found ${results.length} results via Google Maps');
            
            return results.map((e) {
              final loc = e['geometry']['location'];
              final lat = (loc['lat'] as num).toDouble();
              final lon = (loc['lng'] as num).toDouble();
              return Garage(
                name: e['name'] ?? 'Unnamed Garage',
                address: e['vicinity'] ?? 'Address unavailable',
                lat: lat,
                lon: lon,
                distance: Geolocator.distanceBetween(position!.latitude, position.longitude, lat, lon) / 1000,
              );
            }).toList()..sort((a, b) => a.distance.compareTo(b.distance));
          } else {
             debugPrint('📍 GarageService: Google Maps status: ${data['status']} - ${data['error_message'] ?? ""}');
          }
        }
      } catch (e) {
        debugPrint('📍 GarageService: Google Maps error: $e');
      }
    }

    // 3. Fallback to Overpass API (OpenStreetMap) - Improved for real-time results
    try {
      debugPrint('📍 GarageService: Trying Overpass API fallback...');
      final query = Uri.encodeComponent('''
        [out:json][timeout:25];
        (
          node["amenity"="car_repair"](around:5000,${position.latitude},${position.longitude});
          way["amenity"="car_repair"](around:5000,${position.latitude},${position.longitude});
          node["shop"="car_repair"](around:5000,${position.latitude},${position.longitude});
          way["shop"="car_repair"](around:5000,${position.latitude},${position.longitude});
        );
        out center;
      ''');
      
      final url = 'https://overpass-api.de/api/interpreter?data=$query';

      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final elements = data['elements'] as List;
        debugPrint('📍 GarageService: Found ${elements.length} real results via Overpass');

        return elements.map((e) {
          final lat = (e['lat'] ?? e['center']['lat'] as num).toDouble();
          final lon = (e['lon'] ?? e['center']['lon'] as num).toDouble();
          final tags = e['tags'] ?? {};
          return Garage(
            name: tags['name'] ?? 'Garage',
            address: tags['addr:street'] ?? 'Address via OpenStreetMap',
            lat: lat,
            lon: lon,
            distance: Geolocator.distanceBetween(position!.latitude, position.longitude, lat, lon) / 1000,
          );
        }).toList()..sort((a, b) => a.distance.compareTo(b.distance));
      }
    } catch (e) {
      debugPrint('📍 GarageService: Overpass error: $e');
    }

    // 4. Final empty fallback instead of mock
    return [];
  }
}
