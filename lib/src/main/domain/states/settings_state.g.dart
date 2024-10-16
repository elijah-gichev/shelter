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

  late final _$initAsyncAction =
      AsyncAction('_SettingsStateBase.init', context: context);

  @override
  Future<void> init() {
    return _$initAsyncAction.run(() => super.init());
  }

  late final _$setIsOfflineModeAsyncAction =
      AsyncAction('_SettingsStateBase.setIsOfflineMode', context: context);

  @override
  Future<void> setIsOfflineMode({required bool isOfflineMode}) {
    return _$setIsOfflineModeAsyncAction
        .run(() => super.setIsOfflineMode(isOfflineMode: isOfflineMode));
  }

  late final _$clearAsyncAction =
      AsyncAction('_SettingsStateBase.clear', context: context);

  @override
  Future<void> clear() {
    return _$clearAsyncAction.run(() => super.clear());
  }

  @override
  String toString() {
    return '''
isOfflineMode: ${isOfflineMode}
    ''';
  }
}
