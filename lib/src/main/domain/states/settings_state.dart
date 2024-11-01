import 'dart:async';

import 'package:belgorod_shelter/src/main/data/services/connection_service.dart';
import 'package:belgorod_shelter/src/main/data/storage/settings_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'settings_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class SettingsState = _SettingsStateBase with _$SettingsState;

abstract class _SettingsStateBase with Store {
  _SettingsStateBase({
    required this.settingsStorage,
    required this.connectionService,
  });
  final SettingsStorage settingsStorage;

  final ConnectionService connectionService;

  StreamSubscription<bool>? _hasConnectionSubscription;

  @observable
  bool _isOfflineMode = false;

  @observable
  bool _isNotificationOn = false;

  @computed
  bool get isOfflineMode => _isOfflineMode;

  @computed
  bool get isNotificationOn => _isNotificationOn;

  @computed
  String? get phone => settingsStorage.getPhone();

  @action
  Future<void> init() async {
    _isNotificationOn = settingsStorage.getIsNotificationOnMode();

    _setIsOfflineMode(await connectionService.isConnected());

    _hasConnectionSubscription = connectionService.hasConnectionStream.listen(_setIsOfflineMode);
  }

  @action
  Future<void> switchNotificationOn(bool isOn) async {
    await settingsStorage.setIsNotificationOn(isNotificationOn: isOn);

    _isNotificationOn = isOn;
  }

  @action
  void clear() {
    connectionService.close();
    _hasConnectionSubscription?.cancel();
  }

  @action
  void _setIsOfflineMode(bool isConnected) {
    _isOfflineMode = !isConnected;
  }
}
