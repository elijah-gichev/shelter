import 'dart:math';

import 'package:belgorod_shelter/src/update/presentation/need_update_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

mixin Utils {
  static String normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }

  static String? getPhoneFromJwt(String jwt) {
    const mobileKey = 'mobile';

    final decodedToken = JwtDecoder.decode(jwt);

    if (decodedToken.containsKey(mobileKey)) {
      final mobile = decodedToken[mobileKey];

      return mobile;
    }
    return null;
  }

  static String toBeatifulPhone(String phone) {
    return '+${phone[0]} (${phone.substring(1, 4)}) ${phone.substring(4, 7)}-${phone.substring(7, 9)}-${phone.substring(9)}';
  }

  static const belgorodCenter = Point(latitude: 50.59663591354846, longitude: 36.5876484782292);

  // static const belgorodCenter = Point(latitude: 50.59603155192441, longitude: 36.58745535918012);

  static const belgorodAreaBounding = BoundingBox(
    northEast: Point(latitude: 51.602084, longitude: 37.657348),
    southWest: Point(latitude: 50.294005, longitude: 35.877562),
  );

  // static const belgorodAreaBounding = BoundingBox(
  //   northEast: Point(latitude: 51.773362, longitude: 35.734135),
  //   southWest: Point(latitude: 50.119256, longitude: 7.634770),
  // );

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

  static Future<void> checkNeedUpdate({
    required BuildContext context,
    required bool forceUpgrade,
    required bool recommendUpgrade,
  }) async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (forceUpgrade) {
        await NeedUpdateDialog.show(context, isUpdateRequired: true);
        return;
      }

      if (recommendUpgrade) {
        await NeedUpdateDialog.show(context, isUpdateRequired: false);
        return;
      }
    });
  }

  static Future<String> getAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();

    final appVersion = packageInfo.version;
    final buildNumber = packageInfo.buildNumber;
    final fullVersion = '$appVersion.$buildNumber';

    return fullVersion;
  }
}
