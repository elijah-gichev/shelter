import 'package:alert_api/alert_api.dart';
import 'package:belgorod_shelter/src/alert/domain/models/danger.dart';

extension EventDtoExtensions on EventDto {
  Danger toDanger() {
    return Danger(
      beginDate: begDate,
      name: eventType?.name,
      region: region,
    );
  }
}
