// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SettingsState on _SettingsStateBase, Store {
  Computed<bool>? _$isOfflineModeComputed;

  @override
  bool get isOfflineMode =>
      (_$isOfflineModeComputed ??= Computed<bool>(() => super.isOfflineMode,
              name: '_SettingsStateBase.isOfflineMode'))
          .value;
  Computed<bool>? _$pushEnabledComputed;

  @override
  bool get pushEnabled =>
      (_$pushEnabledComputed ??= Computed<bool>(() => super.pushEnabled,
              name: '_SettingsStateBase.pushEnabled'))
          .value;
  Computed<String?>? _$phoneComputed;

  @override
  String? get phone => (_$phoneComputed ??= Computed<String?>(() => super.phone,
          name: '_SettingsStateBase.phone'))
      .value;
  Computed<bool>? _$forceUpgradeComputed;

  @override
  bool get forceUpgrade =>
      (_$forceUpgradeComputed ??= Computed<bool>(() => super.forceUpgrade,
              name: '_SettingsStateBase.forceUpgrade'))
          .value;
  Computed<bool>? _$recommendUpgradeComputed;

  @override
  bool get recommendUpgrade => (_$recommendUpgradeComputed ??= Computed<bool>(
          () => super.recommendUpgrade,
          name: '_SettingsStateBase.recommendUpgrade'))
      .value;
  Computed<List<UrlResource>>? _$urlResourcesComputed;

  @override
  List<UrlResource> get urlResources => (_$urlResourcesComputed ??=
          Computed<List<UrlResource>>(() => super.urlResources,
              name: '_SettingsStateBase.urlResources'))
      .value;
  Computed<UrlResource?>? _$licenseAggreementComputed;

  @override
  UrlResource? get licenseAggreement => (_$licenseAggreementComputed ??=
          Computed<UrlResource?>(() => super.licenseAggreement,
              name: '_SettingsStateBase.licenseAggreement'))
      .value;
  Computed<UrlResource?>? _$supportBotComputed;

  @override
  UrlResource? get supportBot =>
      (_$supportBotComputed ??= Computed<UrlResource?>(() => super.supportBot,
              name: '_SettingsStateBase.supportBot'))
          .value;
  Computed<UrlResource?>? _$rocketWarningReminderComputed;

  @override
  UrlResource? get rocketWarningReminder => (_$rocketWarningReminderComputed ??=
          Computed<UrlResource?>(() => super.rocketWarningReminder,
              name: '_SettingsStateBase.rocketWarningReminder'))
      .value;
  Computed<String?>? _$appVersionComputed;

  @override
  String? get appVersion =>
      (_$appVersionComputed ??= Computed<String?>(() => super.appVersion,
              name: '_SettingsStateBase.appVersion'))
          .value;
  Computed<bool>? _$showSocialAuthComputed;

  @override
  bool get showSocialAuth =>
      (_$showSocialAuthComputed ??= Computed<bool>(() => super.showSocialAuth,
              name: '_SettingsStateBase.showSocialAuth'))
          .value;

  late final _$_isOfflineModeAtom =
      Atom(name: '_SettingsStateBase._isOfflineMode', context: context);

  @override
  bool get _isOfflineMode {
    _$_isOfflineModeAtom.reportRead();
    return super._isOfflineMode;
  }

  @override
  set _isOfflineMode(bool value) {
    _$_isOfflineModeAtom.reportWrite(value, super._isOfflineMode, () {
      super._isOfflineMode = value;
    });
  }

  late final _$_pushEnabledAtom =
      Atom(name: '_SettingsStateBase._pushEnabled', context: context);

  @override
  bool get _pushEnabled {
    _$_pushEnabledAtom.reportRead();
    return super._pushEnabled;
  }

  @override
  set _pushEnabled(bool value) {
    _$_pushEnabledAtom.reportWrite(value, super._pushEnabled, () {
      super._pushEnabled = value;
    });
  }

  late final _$_configAtom =
      Atom(name: '_SettingsStateBase._config', context: context);

  @override
  Config? get _config {
    _$_configAtom.reportRead();
    return super._config;
  }

  @override
  set _config(Config? value) {
    _$_configAtom.reportWrite(value, super._config, () {
      super._config = value;
    });
  }

  late final _$_urlResourcesAtom =
      Atom(name: '_SettingsStateBase._urlResources', context: context);

  @override
  ObservableList<UrlResource> get _urlResources {
    _$_urlResourcesAtom.reportRead();
    return super._urlResources;
  }

  @override
  set _urlResources(ObservableList<UrlResource> value) {
    _$_urlResourcesAtom.reportWrite(value, super._urlResources, () {
      super._urlResources = value;
    });
  }

  late final _$_forceUpgradeAtom =
      Atom(name: '_SettingsStateBase._forceUpgrade', context: context);

  @override
  bool? get _forceUpgrade {
    _$_forceUpgradeAtom.reportRead();
    return super._forceUpgrade;
  }

  @override
  set _forceUpgrade(bool? value) {
    _$_forceUpgradeAtom.reportWrite(value, super._forceUpgrade, () {
      super._forceUpgrade = value;
    });
  }

  late final _$_recommendUpgradeAtom =
      Atom(name: '_SettingsStateBase._recommendUpgrade', context: context);

  @override
  bool? get _recommendUpgrade {
    _$_recommendUpgradeAtom.reportRead();
    return super._recommendUpgrade;
  }

  @override
  set _recommendUpgrade(bool? value) {
    _$_recommendUpgradeAtom.reportWrite(value, super._recommendUpgrade, () {
      super._recommendUpgrade = value;
    });
  }

  late final _$_appVersionAtom =
      Atom(name: '_SettingsStateBase._appVersion', context: context);

  @override
  String? get _appVersion {
    _$_appVersionAtom.reportRead();
    return super._appVersion;
  }

  @override
  set _appVersion(String? value) {
    _$_appVersionAtom.reportWrite(value, super._appVersion, () {
      super._appVersion = value;
    });
  }

  late final _$initAsyncAction =
      AsyncAction('_SettingsStateBase.init', context: context);

  @override
  Future<void> init() {
    return _$initAsyncAction.run(() => super.init());
  }

  late final _$switchNotificationOnAsyncAction =
      AsyncAction('_SettingsStateBase.switchNotificationOn', context: context);

  @override
  Future<void> switchNotificationOn(bool isOn) {
    return _$switchNotificationOnAsyncAction
        .run(() => super.switchNotificationOn(isOn));
  }

  late final _$_SettingsStateBaseActionController =
      ActionController(name: '_SettingsStateBase', context: context);

  @override
  void clear() {
    final _$actionInfo = _$_SettingsStateBaseActionController.startAction(
        name: '_SettingsStateBase.clear');
    try {
      return super.clear();
    } finally {
      _$_SettingsStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _setIsOfflineMode(bool isConnected) {
    final _$actionInfo = _$_SettingsStateBaseActionController.startAction(
        name: '_SettingsStateBase._setIsOfflineMode');
    try {
      return super._setIsOfflineMode(isConnected);
    } finally {
      _$_SettingsStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isOfflineMode: ${isOfflineMode},
pushEnabled: ${pushEnabled},
phone: ${phone},
forceUpgrade: ${forceUpgrade},
recommendUpgrade: ${recommendUpgrade},
urlResources: ${urlResources},
licenseAggreement: ${licenseAggreement},
supportBot: ${supportBot},
rocketWarningReminder: ${rocketWarningReminder},
appVersion: ${appVersion},
showSocialAuth: ${showSocialAuth}
    ''';
  }
}
