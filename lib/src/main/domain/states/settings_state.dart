import 'dart:async';
import 'dart:math' as math;

import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/auth/domain/repositories/auth_repository.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/data/services/connection_service.dart';
import 'package:belgorod_shelter/src/main/data/services/notification_service.dart';
import 'package:belgorod_shelter/src/main/data/storage/fcm_storage.dart';
import 'package:belgorod_shelter/src/main/data/storage/settings_storage.dart';
import 'package:belgorod_shelter/src/main/domain/models/config.dart';
import 'package:belgorod_shelter/src/main/domain/models/url_resource.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/config_repository.dart';
// ignore: depend_on_referenced_packages
import 'package:collection/collection.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'settings_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class SettingsState = _SettingsStateBase with _$SettingsState;

abstract class _SettingsStateBase with Store {
  _SettingsStateBase({
    required this.settingsStorage,
    required this.fcmStorage,
    required this.tokenStorage,
    required this.connectionService,
    required this.configRepository,
    required this.authRepository,
    required this.notificationService,
  });
  final SettingsStorage settingsStorage;

  final FcmStorage fcmStorage;

  final TokenStorage tokenStorage;

  final ConfigRepository configRepository;

  final AuthRepository authRepository;

  final ConnectionService connectionService;

  final NotificationService notificationService;

  StreamSubscription<bool>? _hasConnectionSubscription;

  @observable
  bool _isOfflineMode = false;

  @observable
  bool _pushEnabled = false;

  @observable
  Config? _config;

  @observable
  // ignore: prefer_final_fields
  ObservableList<UrlResource> _urlResources = ObservableList();

  @observable
  bool? _forceUpgrade;

  @observable
  bool? _recommendUpgrade;

  @observable
  String? _appVersion;

  @computed
  bool get isOfflineMode => _isOfflineMode;

  @computed
  bool get pushEnabled => _pushEnabled;

  @computed
  String? get phone => settingsStorage.getPhone();

  @computed
  bool get forceUpgrade => _forceUpgrade ?? false;

  @computed
  bool get recommendUpgrade => _recommendUpgrade ?? false;

  @computed
  List<UrlResource> get urlResources => _urlResources.where((u) => u != supportBot && u != rocketWarningReminder).toList();

  @computed
  UrlResource? get licenseAggreement => _urlResources.firstWhereOrNull((r) => r.id == 'license');

  @computed
  UrlResource? get supportBot => _urlResources.firstWhereOrNull((r) => r.id == 'support');

  @computed
  UrlResource? get rocketWarningReminder => _urlResources.firstWhereOrNull((r) => r.id == 'safety');

  @computed
  String? get appVersion => _appVersion;

  @computed
  bool get showSocialAuth => _config?.showSocialAuth ?? false;

  @action
  Future<void> init() async {
    await notificationService.init();

    _pushEnabled = await fcmStorage.getPushEnabled();

    await _initConfig();

    _setIsOfflineMode(await connectionService.isConnected());

    _hasConnectionSubscription = connectionService.hasConnectionStream.listen(_setIsOfflineMode);
  }

  Future<void> _initConfig() async {
    final fullVersion = await Utils.getAppVersion();
    _appVersion = fullVersion;

    final result = await configRepository.getConfig();

    switch (result) {
      case SuccessResult(:final value):
        _config = value;

        _urlResources
          ..clear()
          ..addAll(value.urlResources);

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
    final fcmToken = await fcmStorage.getToken();
    final authToken = tokenStorage.getJWT();

    if (fcmToken == null || authToken == null) {
      return;
    }

    await authRepository.configurePush(
      fcmToken: fcmToken,
      pushEnabled: isOn,
      authToken: authToken,
    );

    await fcmStorage.setPushEnabled(isOn);

    _pushEnabled = isOn;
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
