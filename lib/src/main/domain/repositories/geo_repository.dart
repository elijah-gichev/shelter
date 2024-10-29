import 'dart:async';

import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:yandex_geocoder/yandex_geocoder.dart' as yandex_geocoder;
import 'package:yandex_mapkit/yandex_mapkit.dart';

@singleton
class GeoRepository {
  GeoRepository(this.yandexGeocoder);

  final yandex_geocoder.YandexGeocoder yandexGeocoder;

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

  Future<Result<String>> getYandexAddressFromPoint(Point point) async {
    try {
      final yandex_geocoder.GeocodeResponse geocodeFromPoint = await yandexGeocoder.getGeocode(
        yandex_geocoder.ReverseGeocodeRequest(
          pointGeocode: (lat: point.latitude, lon: point.longitude),
          lang: yandex_geocoder.Lang.ru,
        ),
      );

      final address = geocodeFromPoint.firstFullAddress.formattedAddress!;

      return SuccessResult(address);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<Point>> getYandexPointFromAddress(String address) async {
    try {
      final yandex_geocoder.GeocodeResponse geocodeFromAddress = await yandexGeocoder.getGeocode(
        yandex_geocoder.DirectGeocodeRequest(
          addressGeocode: address,
          lang: yandex_geocoder.Lang.ru,
        ),
      );

      final res = geocodeFromAddress.firstPoint;
      final point = Point(latitude: res!.lat, longitude: res.lon);

      return SuccessResult(point);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }
}
