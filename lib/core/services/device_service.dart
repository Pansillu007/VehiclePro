import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_service.g.dart';

@riverpod
class LocationService extends _$LocationService {
  @override
  Future<Position> build() async {
    return _determinePosition();
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) throw Exception('Location services are disabled.');

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) throw Exception('Location permissions are denied');
    }
    
    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition();
  }

  Future<String> getAddressFromLatLng(Position position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        return "${place.locality ?? place.subAdministrativeArea ?? ''}, ${place.country ?? ''}";
      }
    } catch (e) {
      return "Location unavailable";
    }
    return "Unknown Location";
  }
}

@riverpod
Future<String> currentAddress(CurrentAddressRef ref) async {
  final position = await ref.watch(locationServiceProvider.future);
  final notifier = ref.read(locationServiceProvider.notifier);
  return notifier.getAddressFromLatLng(position);
}
