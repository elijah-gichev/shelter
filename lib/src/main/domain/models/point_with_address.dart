import 'package:yandex_mapkit/yandex_mapkit.dart';

class PointWithAddress {
  PointWithAddress({
    required this.point,
    required this.address,
  });

  final Point point;
  final String? address;
}
