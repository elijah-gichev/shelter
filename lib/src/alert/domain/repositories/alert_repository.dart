import 'package:alert_api/alert_api.dart';
import 'package:belgorod_shelter/src/alert/data/extensions/event_dto_extensions.dart';
import 'package:belgorod_shelter/src/alert/data/extensions/event_type_dto_extensions.dart';
import 'package:belgorod_shelter/src/alert/domain/models/danger.dart';
import 'package:belgorod_shelter/src/alert/domain/models/danger_status.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:injectable/injectable.dart';

@singleton
class AlertRepository {
  const AlertRepository(
    this.alertApi,
  );

  final EventControllerApi alertApi;

  Future<Result<DangerStatus>> getDangerStatus() async {
    try {
      final dangerStatusRes = await alertApi.getDangerStatus();

      return SuccessResult(dangerStatusRes.data!.toDangerStatus());
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<List<Danger>>> getActiveDangers() async {
    try {
      final dangersRes = await alertApi.getActiveDangers();

      final dangers = dangersRes.data?.map((d) => d.toDanger()).toList() ?? [];

      return SuccessResult(dangers);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }
}
