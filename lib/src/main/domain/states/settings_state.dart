import 'dart:async';

import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/main/data/services/connection_service.dart';
import 'package:belgorod_shelter/src/main/data/storage/settings_storage.dart';
import 'package:belgorod_shelter/src/main/domain/models/config.dart';
import 'package:belgorod_shelter/src/main/domain/models/policy_links.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/config_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:package_info_plus/package_info_plus.dart';

part 'settings_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class SettingsState = _SettingsStateBase with _$SettingsState;

abstract class _SettingsStateBase with Store {
  _SettingsStateBase({
    required this.settingsStorage,
    required this.connectionService,
    required this.configRepository,
  });
  final SettingsStorage settingsStorage;

  final ConfigRepository configRepository;

  final ConnectionService connectionService;

  StreamSubscription<bool>? _hasConnectionSubscription;

  @observable
  bool _isOfflineMode = false;

  @observable
  bool _isNotificationOn = false;

  @observable
  Config? _config;

  @observable
  String? _supportBotLink;

  @observable
  PolicyLinks? _policyLinks;

  @computed
  bool get isOfflineMode => _isOfflineMode;

  @computed
  bool get isNotificationOn => _isNotificationOn;

  @computed
  String? get phone => settingsStorage.getPhone();

  @computed
  bool get forceUpgrade => _config?.forceUpgrade ?? false;

  @computed
  bool get recommendUpgrade => _config?.recommendUpgrade ?? false;

  @computed
  String? get supportBotLink => _supportBotLink;

  @computed
  PolicyLinks? get policyLinks => _policyLinks;

  @action
  Future<void> init() async {
    _isNotificationOn = settingsStorage.getIsNotificationOnMode();

    await _initNeedUpdateConfig();

    await _initLinksConfig();

    _setIsOfflineMode(await connectionService.isConnected());

    _hasConnectionSubscription = connectionService.hasConnectionStream.listen(_setIsOfflineMode);
  }

  Future<void> _initNeedUpdateConfig() async {
    final packageInfo = await PackageInfo.fromPlatform();

    final appVersion = packageInfo.version;
    final buildNumber = packageInfo.buildNumber;
    final fullVersion = '$appVersion.$buildNumber';

    final result = await configRepository.getNeedUpdate(fullVersion);

    switch (result) {
      case SuccessResult(:final value):
        _config = value;
        return;
      case FailedResult():
        return;
    }
  }

  Future<void> _initLinksConfig() async {
    final supportBotLinkResult = await configRepository.getSupportBotLink();

    final policyLinksResult = await configRepository.getPolicyLinks();

    switch (supportBotLinkResult) {
      case SuccessResult(:final value):
        _supportBotLink = value;
        break;
      case FailedResult():
        break;
    }

    switch (policyLinksResult) {
      case SuccessResult(:final value):
        _policyLinks = value;
        return;
      case FailedResult():
        return;
    }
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
