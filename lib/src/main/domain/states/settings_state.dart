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

  @observable
  bool _isOfflineMode = false;

  @computed
  bool get isOfflineMode => _isOfflineMode;

  @action
  Future<void> init() async {
    _isOfflineMode = await connectionService.isConnected();
  }

  // @action
  // Future<void> setIsOfflineMode({required bool isOfflineMode}) async {
  //   _isOfflineMode = isOfflineMode;
  //   await notificationsStorage.setIsOfflineMode(isOfflineMode: isOfflineMode);
  // }

  // @action
  // Future<void> clear() async {
  //   await notificationsStorage.clear();
  // }
}
