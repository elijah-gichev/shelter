import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

@singleton
class GeoRepository {
  LocationPermission? _userLocationPermission;

  Point? _currentPoint;

  bool get isUserLocationPermissionsAllowed => _userLocationPermission == LocationPermission.whileInUse || _userLocationPermission == LocationPermission.always;

  bool get isUserLocationPermissionsDenied => _userLocationPermission == LocationPermission.denied || _userLocationPermission == LocationPermission.deniedForever;

  bool get isLocationPermissionChanged => _userLocationPermission != LocationPermission.denied;

  Point? get currentPoint => _currentPoint;

  Future<void> initialize() async {
    await _checkPermissions();

    _currentPoint = await _fetchCurrentLocation(isUserLocationPermissionsAllowed);
  }

  Future<void> _checkPermissions() async {
    try {
      _userLocationPermission = await Geolocator.checkPermission();

      if (isUserLocationPermissionsDenied) {
        _userLocationPermission = await Geolocator.requestPermission();
      }
    } catch (e) {
      _userLocationPermission = LocationPermission.denied;
    }
  }

  Future<Point?> _fetchCurrentLocation(bool isUserLocationPermissionsAllowed) async {
    Point? point;
    if (isUserLocationPermissionsAllowed) {
      final position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.low, timeLimit: const Duration(seconds: 5));
      point = Point(latitude: position.latitude, longitude: position.longitude);
    }

    return point;
  }
}
