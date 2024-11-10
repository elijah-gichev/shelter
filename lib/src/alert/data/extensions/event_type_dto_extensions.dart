import 'package:alert_api/alert_api.dart';
import 'package:belgorod_shelter/src/alert/domain/models/danger_status.dart';

extension EventTypeDtoExtensions on EventTypeDto {
  DangerStatus toDangerStatus() {
    if (level == 0) {
      return DangerStatus.clear;
    }

    if (level == 1) {
      return DangerStatus.droneDanger;
    }

    if (level == 2) {
      return DangerStatus.rocketDanger;
    }

    return DangerStatus.clear;
  }
}
