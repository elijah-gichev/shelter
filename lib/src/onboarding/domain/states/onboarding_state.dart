import 'package:belgorod_shelter/src/onboarding/data/storage/launch_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'onboarding_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class OnboardingState = _OnboardingStateBase with _$OnboardingState;

abstract class _OnboardingStateBase with Store {
  _OnboardingStateBase(this.launchStorage);

  @protected
  final LaunchStorage launchStorage;

  @observable
  int _currentIndex = 0;

  @computed
  int get currentIndex => _currentIndex;

  @computed
  bool get isFirstLaunch => _isFirstLaunch;

  @observable
  bool _isFirstLaunch = true;

  final onboardingSize = 4;

  @action
  void nextIndex() {
    if (_currentIndex == onboardingSize - 1) {
      return;
    }
    _currentIndex = (_currentIndex + 1) % onboardingSize;
  }

  @action
  void prevIndex() {
    if (_currentIndex == 0) {
      return;
    }
    _currentIndex = (_currentIndex - 1) % onboardingSize;
  }

  @action
  Future<void> init() async {
    _isFirstLaunch = launchStorage.isFirstLaunch();

    if (_isFirstLaunch) {
      await launchStorage.setFirstLaunch();
      _isFirstLaunch = false;
    }
  }
}
