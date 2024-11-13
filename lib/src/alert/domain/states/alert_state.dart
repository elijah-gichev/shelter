import 'package:belgorod_shelter/src/alert/domain/models/danger.dart';
import 'package:belgorod_shelter/src/alert/domain/models/danger_status.dart';
import 'package:belgorod_shelter/src/alert/domain/repositories/alert_repository.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'alert_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class AlertState = _AlertStateBase with _$AlertState;

abstract class _AlertStateBase with Store {
  _AlertStateBase({
    required this.alertRepository,
  });
  final AlertRepository alertRepository;

  @observable
  DangerStatus? _dangerStatus;

  @observable
  // ignore: prefer_final_fields
  ObservableList<Danger> _dangers = ObservableList();

  @observable
  // ignore: prefer_final_fields
  ExecuteStatus _loadStatus = ExecuteStatus.undefined;

  @computed
  DangerStatus get dangerStatus => _dangerStatus ?? DangerStatus.clear;

  @computed
  List<Danger> get dangers => _dangers.toList();

  @computed
  ExecuteStatus get loadStatus => _loadStatus;

  @action
  Future<void> updateAlertStatus() async {
    await _loadDangers();
  }

  Future<void> _loadDangers() async {
    _loadStatus = ExecuteStatus.loading;

    final dangerStatusResult = await alertRepository.getDangerStatus();

    switch (dangerStatusResult) {
      case SuccessResult<DangerStatus>(:final value):
        _dangerStatus = value;
        break;
      case FailedResult<DangerStatus>():
        _loadStatus = ExecuteStatus.failed;
        return;
    }

    final activeDangersResult = await alertRepository.getActiveDangers();

    switch (activeDangersResult) {
      case SuccessResult<List<Danger>>(:final value):
        _dangers
          ..clear()
          ..addAll(value);
        _loadStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _loadStatus = ExecuteStatus.failed;
        return;
    }
  }
}
