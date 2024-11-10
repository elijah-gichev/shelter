import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';

enum DangerStatus {
  clear,
  droneDanger,
  rocketDanger;

  String iconPath() {
    switch (this) {
      case DangerStatus.clear:
        return AppAssets.png.noDangerImg.path;
      case DangerStatus.droneDanger:
        return AppAssets.png.droneDangerImg.path;
      case DangerStatus.rocketDanger:
        return AppAssets.png.rocketDangerImg.path;
    }
  }
}
