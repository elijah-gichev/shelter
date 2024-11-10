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
  Future<void> init() async {
    await _loadDangerStatus();
    await _loadDangers();
  }

  Future<void> _loadDangerStatus() async {
    _loadStatus = ExecuteStatus.loading;

    final result = await alertRepository.getDangerStatus();

    switch (result) {
      case SuccessResult<DangerStatus>(:final value):
        _dangerStatus = value;
        return;
      case FailedResult<DangerStatus>():
        _loadStatus = ExecuteStatus.failed;
        return;
    }
  }

  Future<void> _loadDangers() async {
    _loadStatus = ExecuteStatus.loading;

    final result = await alertRepository.getActiveDangers();

    switch (result) {
      case SuccessResult<List<Danger>>(:final value):
        _dangers
          ..clear()
          ..addAll(value);
        return;
      case FailedResult():
        _loadStatus = ExecuteStatus.failed;
        return;
    }
  }
}
