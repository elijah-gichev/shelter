import 'dart:async';
import 'dart:math' as math;

import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/main/data/services/connection_service.dart';
import 'package:belgorod_shelter/src/main/data/storage/settings_storage.dart';
import 'package:belgorod_shelter/src/main/domain/models/config.dart';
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
  String? _licenseAggreementLink;

  @observable
  bool? _forceUpgrade;

  @observable
  bool? _recommendUpgrade;

  @computed
  bool get isOfflineMode => _isOfflineMode;

  @computed
  bool get isNotificationOn => _isNotificationOn;

  @computed
  String? get phone => settingsStorage.getPhone();

  @computed
  bool get forceUpgrade => _forceUpgrade ?? false;

  @computed
  bool get recommendUpgrade => _recommendUpgrade ?? false;

  @computed
  String? get supportBotLink => _supportBotLink;

  @computed
  String? get licenseAggreementLink => _licenseAggreementLink;

  @action
  Future<void> init() async {
    _isNotificationOn = settingsStorage.getIsNotificationOnMode();

    await _initConfig();

    _setIsOfflineMode(await connectionService.isConnected());

    _hasConnectionSubscription = connectionService.hasConnectionStream.listen(_setIsOfflineMode);
  }

  Future<void> _initConfig() async {
    final packageInfo = await PackageInfo.fromPlatform();

    final appVersion = packageInfo.version;
    final buildNumber = packageInfo.buildNumber;
    final fullVersion = '$appVersion.$buildNumber';

    final result = await configRepository.getConfig();

    switch (result) {
      case SuccessResult(:final value):
        _config = value;
        _supportBotLink = value.supportBotLink;
        _licenseAggreementLink = value.licenseAggrementLink;

        final forceUpgradeVersion = value.forceUpgradeVersion;
        final recommendUpgradeVersion = value.recommendUpgradeVersion;

        _forceUpgrade = forceUpgradeVersion == null ? null : _compareVersions(fullVersion, forceUpgradeVersion) < 0;

        _recommendUpgrade = recommendUpgradeVersion == null ? null : _compareVersions(fullVersion, recommendUpgradeVersion) < 0;
        return;
      case FailedResult():
        return;
    }
  }

  int _compareVersions(String version1, String version2) {
    final List<int> version1Parts = version1.split('.').map(int.parse).toList();
    final List<int> version2Parts = version2.split('.').map(int.parse).toList();

    final int minLength = math.min(version1Parts.length, version2Parts.length);
    for (int i = 0; i < minLength; i++) {
      if (version1Parts[i] < version2Parts[i]) {
        return -1;
      } else if (version1Parts[i] > version2Parts[i]) {
        return 1;
      }
    }

    if (version1Parts.length < version2Parts.length) {
      return -1;
    } else if (version1Parts.length > version2Parts.length) {
      return 1;
    }

    return 0;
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
