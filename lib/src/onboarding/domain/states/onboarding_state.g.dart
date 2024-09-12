// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$OnboardingState on _OnboardingStateBase, Store {
  Computed<int>? _$currentIndexComputed;

  @override
  int get currentIndex =>
      (_$currentIndexComputed ??= Computed<int>(() => super.currentIndex,
              name: '_OnboardingStateBase.currentIndex'))
          .value;
  Computed<bool>? _$isFirstLaunchComputed;

  @override
  bool get isFirstLaunch =>
      (_$isFirstLaunchComputed ??= Computed<bool>(() => super.isFirstLaunch,
              name: '_OnboardingStateBase.isFirstLaunch'))
          .value;

  late final _$_currentIndexAtom =
      Atom(name: '_OnboardingStateBase._currentIndex', context: context);

  @override
  int get _currentIndex {
    _$_currentIndexAtom.reportRead();
    return super._currentIndex;
  }

  @override
  set _currentIndex(int value) {
    _$_currentIndexAtom.reportWrite(value, super._currentIndex, () {
      super._currentIndex = value;
    });
  }

  late final _$_isFirstLaunchAtom =
      Atom(name: '_OnboardingStateBase._isFirstLaunch', context: context);

  @override
  bool get _isFirstLaunch {
    _$_isFirstLaunchAtom.reportRead();
    return super._isFirstLaunch;
  }

  @override
  set _isFirstLaunch(bool value) {
    _$_isFirstLaunchAtom.reportWrite(value, super._isFirstLaunch, () {
      super._isFirstLaunch = value;
    });
  }

  late final _$initAsyncAction =
      AsyncAction('_OnboardingStateBase.init', context: context);

  @override
  Future<void> init() {
    return _$initAsyncAction.run(() => super.init());
  }

  late final _$_OnboardingStateBaseActionController =
      ActionController(name: '_OnboardingStateBase', context: context);

  @override
  void nextIndex() {
    final _$actionInfo = _$_OnboardingStateBaseActionController.startAction(
        name: '_OnboardingStateBase.nextIndex');
    try {
      return super.nextIndex();
    } finally {
      _$_OnboardingStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void prevIndex() {
    final _$actionInfo = _$_OnboardingStateBaseActionController.startAction(
        name: '_OnboardingStateBase.prevIndex');
    try {
      return super.prevIndex();
    } finally {
      _$_OnboardingStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
currentIndex: ${currentIndex},
isFirstLaunch: ${isFirstLaunch}
    ''';
  }
}
