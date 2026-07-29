import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

enum LocationPermissionStatus { granted, denied, deniedForever, serviceOff }

typedef LocationCoords = ({double lat, double lng});

class LocationService {
  const LocationService();

  Future<LocationPermissionStatus> ensurePermission() async {
    final svc = await Geolocator.isLocationServiceEnabled();
    if (!svc) return LocationPermissionStatus.serviceOff;
    var p = await Geolocator.checkPermission();
    if (p == LocationPermission.denied) {
      p = await Geolocator.requestPermission();
    }
    return switch (p) {
      LocationPermission.always ||
      LocationPermission.whileInUse => LocationPermissionStatus.granted,
      LocationPermission.deniedForever =>
        LocationPermissionStatus.deniedForever,
      _ => LocationPermissionStatus.denied,
    };
  }

  Future<LocationCoords?> getCurrentPosition({
    Duration timeout = const Duration(seconds: 8),
  }) async {
    final status = await ensurePermission();
    if (status != LocationPermissionStatus.granted) return null;
    final pos = await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: timeout,
      ),
    );
    return (lat: pos.latitude, lng: pos.longitude);
  }
}

final locationServiceProvider = Provider<LocationService>((ref) {
  return const LocationService();
});
