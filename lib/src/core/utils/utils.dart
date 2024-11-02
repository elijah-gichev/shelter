import 'dart:math';

import 'package:yandex_mapkit/yandex_mapkit.dart';

mixin Utils {
  static String normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }

  static const belgorodCenter = Point(latitude: 50.595382, longitude: 36.587177);

  static const belgorodAreaBounding = BoundingBox(
    northEast: Point(latitude: 51.602084, longitude: 37.657348),
    southWest: Point(latitude: 50.294005, longitude: 35.877562),
  );

  static bool isBeyondBelgorodRadius({
    required Point point,
  }) {
    const maxDistance = 30; //in kilometers

    final dist = gaversinusDistance(
      lat1: belgorodCenter.latitude,
      lng1: belgorodCenter.longitude,
      lat2: point.latitude,
      lng2: point.longitude,
    );

    final isBeyond = dist >= maxDistance;
    return isBeyond;
  }

  static double gaversinusDistance({
    required double lat1,
    required double lng1,
    required double lat2,
    required double lng2,
  }) {
    const double R = 6371; // радиус Земли в км.
    final lat = (lat2 - lat1) * (pi / 180);
    final lon = (lng2 - lng1) * (pi / 180);

    // strange var which will use below
    final rez = sin(lat / 2) * sin(lat / 2) + cos(lat1 * (pi / 180)) * cos(lat2 * (pi / 180)) * sin(lon / 2) * sin(lon / 2);

    final dist = 2 * R * atan2(sqrt(rez), sqrt(1 - rez));

    return dist;
  }
}
