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
  Computed<bool>? _$isNotificationOnComputed;

  @override
  bool get isNotificationOn => (_$isNotificationOnComputed ??= Computed<bool>(
          () => super.isNotificationOn,
          name: '_SettingsStateBase.isNotificationOn'))
      .value;
  Computed<String?>? _$phoneComputed;

  @override
  String? get phone => (_$phoneComputed ??= Computed<String?>(() => super.phone,
          name: '_SettingsStateBase.phone'))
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

  late final _$_isNotificationOnAtom =
      Atom(name: '_SettingsStateBase._isNotificationOn', context: context);

  @override
  bool get _isNotificationOn {
    _$_isNotificationOnAtom.reportRead();
    return super._isNotificationOn;
  }

  @override
  set _isNotificationOn(bool value) {
    _$_isNotificationOnAtom.reportWrite(value, super._isNotificationOn, () {
      super._isNotificationOn = value;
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
isNotificationOn: ${isNotificationOn},
phone: ${phone}
    ''';
  }
}
