import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';

class FuelStation {
  final String name;
  final String address;
  final double lat;
  final double lon;
  final double distance;

  FuelStation({
    required this.name,
    required this.address,
    required this.lat,
    required this.lon,
    required this.distance,
  });
}

class FuelService {
  static Future<List<FuelStation>> getNearbyFuelStations() async {
    debugPrint('⛽ FuelService: Starting search...');
    
    Position? position;
    try {
      position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 10),
      );
    } catch (e) {
      debugPrint('⛽ FuelService: Error getting position: $e');
      position = await Geolocator.getLastKnownPosition();
    }

    if (position == null) {
      debugPrint('⛽ FuelService: Could not determine location.');
      throw Exception('Could not determine location. Please enable GPS.');
    }

    // 1. Try Google Maps API
    if (AppConstants.googleMapsApiKey != 'YOUR_GOOGLE_MAPS_API_KEY_HERE' && 
        AppConstants.googleMapsApiKey.isNotEmpty) {
      try {
        final url = 'https://maps.googleapis.com/maps/api/place/nearbysearch/json?'
            'location=${position.latitude},${position.longitude}'
            '&radius=5000'
            '&type=gas_station'
            '&key=${AppConstants.googleMapsApiKey}';

        final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          if (data['status'] == 'OK') {
            final results = data['results'] as List;
            return results.map((e) {
              final loc = e['geometry']['location'];
              final lat = (loc['lat'] as num).toDouble();
              final lon = (loc['lng'] as num).toDouble();
              return FuelStation(
                name: e['name'] ?? 'Unnamed Fuel Station',
                address: e['vicinity'] ?? 'Address unavailable',
                lat: lat,
                lon: lon,
                distance: Geolocator.distanceBetween(position!.latitude, position.longitude, lat, lon) / 1000,
              );
            }).toList()..sort((a, b) => a.distance.compareTo(b.distance));
          }
        }
      } catch (e) {
        debugPrint('⛽ FuelService: Google Maps error: $e');
      }
    }

    // 2. Fallback to Overpass API (OpenStreetMap) - Improved for real-time results
    try {
      debugPrint('⛽ FuelService: Trying Overpass API fallback...');
      // Searching for amenity=fuel on nodes, ways, and relations within 5km
      final query = Uri.encodeComponent('''
        [out:json][timeout:25];
        (
          node["amenity"="fuel"](around:5000,${position.latitude},${position.longitude});
          way["amenity"="fuel"](around:5000,${position.latitude},${position.longitude});
          relation["amenity"="fuel"](around:5000,${position.latitude},${position.longitude});
        );
        out center;
      ''');
      
      final url = 'https://overpass-api.de/api/interpreter?data=$query';

      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final elements = data['elements'] as List;
        debugPrint('⛽ FuelService: Found ${elements.length} real results via Overpass');

        return elements.map((e) {
          // Overpass returns 'center' for ways/relations with 'out center'
          final lat = (e['lat'] ?? e['center']['lat'] as num).toDouble();
          final lon = (e['lon'] ?? e['center']['lon'] as num).toDouble();
          final tags = e['tags'] ?? {};
          
          final name = tags['name'] ?? tags['brand'] ?? tags['operator'] ?? 'Fuel Station';
          final street = tags['addr:street'] ?? '';
          final city = tags['addr:city'] ?? '';
          final address = street.isNotEmpty ? '$street, $city' : 'Address via OpenStreetMap';
          
          return FuelStation(
            name: name,
            address: address,
            lat: lat,
            lon: lon,
            distance: Geolocator.distanceBetween(position!.latitude, position.longitude, lat, lon) / 1000,
          );
        }).toList()..sort((a, b) => a.distance.compareTo(b.distance));
      }
    } catch (e) {
      debugPrint('⛽ FuelService: Overpass error: $e');
    }

    // 3. Final empty fallback instead of mock
    return [];
  }
}
