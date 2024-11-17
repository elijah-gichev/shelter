// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AuthState on _AuthStateBase, Store {
  Computed<Duration>? _$retryDurationComputed;

  @override
  Duration get retryDuration =>
      (_$retryDurationComputed ??= Computed<Duration>(() => super.retryDuration,
              name: '_AuthStateBase.retryDuration'))
          .value;
  Computed<InputValue<String?>>? _$phoneComputed;

  @override
  InputValue<String?> get phone =>
      (_$phoneComputed ??= Computed<InputValue<String?>>(() => super.phone,
              name: '_AuthStateBase.phone'))
          .value;
  Computed<InputValue<String?>>? _$verifyCodeComputed;

  @override
  InputValue<String?> get verifyCode => (_$verifyCodeComputed ??=
          Computed<InputValue<String?>>(() => super.verifyCode,
              name: '_AuthStateBase.verifyCode'))
      .value;
  Computed<Uri?>? _$yandexLoginUriComputed;

  @override
  Uri? get yandexLoginUri =>
      (_$yandexLoginUriComputed ??= Computed<Uri?>(() => super.yandexLoginUri,
              name: '_AuthStateBase.yandexLoginUri'))
          .value;
  Computed<Uri?>? _$vkLoginUriComputed;

  @override
  Uri? get vkLoginUri =>
      (_$vkLoginUriComputed ??= Computed<Uri?>(() => super.vkLoginUri,
              name: '_AuthStateBase.vkLoginUri'))
          .value;
  Computed<ExecuteStatus>? _$loginStatusComputed;

  @override
  ExecuteStatus get loginStatus => (_$loginStatusComputed ??=
          Computed<ExecuteStatus>(() => super.loginStatus,
              name: '_AuthStateBase.loginStatus'))
      .value;
  Computed<ExecuteStatus>? _$socialLoginStatusComputed;

  @override
  ExecuteStatus get socialLoginStatus => (_$socialLoginStatusComputed ??=
          Computed<ExecuteStatus>(() => super.socialLoginStatus,
              name: '_AuthStateBase.socialLoginStatus'))
      .value;
  Computed<ExecuteStatus>? _$confirmationStatusComputed;

  @override
  ExecuteStatus get confirmationStatus => (_$confirmationStatusComputed ??=
          Computed<ExecuteStatus>(() => super.confirmationStatus,
              name: '_AuthStateBase.confirmationStatus'))
      .value;
  Computed<ExecuteStatus>? _$retryDurationStatusComputed;

  @override
  ExecuteStatus get retryDurationStatus => (_$retryDurationStatusComputed ??=
          Computed<ExecuteStatus>(() => super.retryDurationStatus,
              name: '_AuthStateBase.retryDurationStatus'))
      .value;
  Computed<bool>? _$canAuthComputed;

  @override
  bool get canAuth => (_$canAuthComputed ??=
          Computed<bool>(() => super.canAuth, name: '_AuthStateBase.canAuth'))
      .value;
  Computed<bool>? _$canAuthConfirmationComputed;

  @override
  bool get canAuthConfirmation => (_$canAuthConfirmationComputed ??=
          Computed<bool>(() => super.canAuthConfirmation,
              name: '_AuthStateBase.canAuthConfirmation'))
      .value;

  late final _$_phoneAtom =
      Atom(name: '_AuthStateBase._phone', context: context);

  @override
  InputValue<String?> get _phone {
    _$_phoneAtom.reportRead();
    return super._phone;
  }

  @override
  set _phone(InputValue<String?> value) {
    _$_phoneAtom.reportWrite(value, super._phone, () {
      super._phone = value;
    });
  }

  late final _$_verifyCodeAtom =
      Atom(name: '_AuthStateBase._verifyCode', context: context);

  @override
  InputValue<String?> get _verifyCode {
    _$_verifyCodeAtom.reportRead();
    return super._verifyCode;
  }

  @override
  set _verifyCode(InputValue<String?> value) {
    _$_verifyCodeAtom.reportWrite(value, super._verifyCode, () {
      super._verifyCode = value;
    });
  }

  late final _$_yandexLoginUriAtom =
      Atom(name: '_AuthStateBase._yandexLoginUri', context: context);

  @override
  Uri? get _yandexLoginUri {
    _$_yandexLoginUriAtom.reportRead();
    return super._yandexLoginUri;
  }

  @override
  set _yandexLoginUri(Uri? value) {
    _$_yandexLoginUriAtom.reportWrite(value, super._yandexLoginUri, () {
      super._yandexLoginUri = value;
    });
  }

  late final _$_vkLoginUriAtom =
      Atom(name: '_AuthStateBase._vkLoginUri', context: context);

  @override
  Uri? get _vkLoginUri {
    _$_vkLoginUriAtom.reportRead();
    return super._vkLoginUri;
  }

  @override
  set _vkLoginUri(Uri? value) {
    _$_vkLoginUriAtom.reportWrite(value, super._vkLoginUri, () {
      super._vkLoginUri = value;
    });
  }

  late final _$_loginStatusAtom =
      Atom(name: '_AuthStateBase._loginStatus', context: context);

  @override
  ExecuteStatus get _loginStatus {
    _$_loginStatusAtom.reportRead();
    return super._loginStatus;
  }

  @override
  set _loginStatus(ExecuteStatus value) {
    _$_loginStatusAtom.reportWrite(value, super._loginStatus, () {
      super._loginStatus = value;
    });
  }

  late final _$_socialLoginStatusAtom =
      Atom(name: '_AuthStateBase._socialLoginStatus', context: context);

  @override
  ExecuteStatus get _socialLoginStatus {
    _$_socialLoginStatusAtom.reportRead();
    return super._socialLoginStatus;
  }

  @override
  set _socialLoginStatus(ExecuteStatus value) {
    _$_socialLoginStatusAtom.reportWrite(value, super._socialLoginStatus, () {
      super._socialLoginStatus = value;
    });
  }

  late final _$_confirmationStatusAtom =
      Atom(name: '_AuthStateBase._confirmationStatus', context: context);

  @override
  ExecuteStatus get _confirmationStatus {
    _$_confirmationStatusAtom.reportRead();
    return super._confirmationStatus;
  }

  @override
  set _confirmationStatus(ExecuteStatus value) {
    _$_confirmationStatusAtom.reportWrite(value, super._confirmationStatus, () {
      super._confirmationStatus = value;
    });
  }

  late final _$_retryDurationStatusAtom =
      Atom(name: '_AuthStateBase._retryDurationStatus', context: context);

  @override
  ExecuteStatus get _retryDurationStatus {
    _$_retryDurationStatusAtom.reportRead();
    return super._retryDurationStatus;
  }

  @override
  set _retryDurationStatus(ExecuteStatus value) {
    _$_retryDurationStatusAtom.reportWrite(value, super._retryDurationStatus,
        () {
      super._retryDurationStatus = value;
    });
  }

  late final _$_retryDurationAtom =
      Atom(name: '_AuthStateBase._retryDuration', context: context);

  @override
  Duration get _retryDuration {
    _$_retryDurationAtom.reportRead();
    return super._retryDuration;
  }

  @override
  set _retryDuration(Duration value) {
    _$_retryDurationAtom.reportWrite(value, super._retryDuration, () {
      super._retryDuration = value;
    });
  }

  late final _$loginAsyncAction =
      AsyncAction('_AuthStateBase.login', context: context);

  @override
  Future<void> login() {
    return _$loginAsyncAction.run(() => super.login());
  }

  late final _$loginConfirmationAsyncAction =
      AsyncAction('_AuthStateBase.loginConfirmation', context: context);

  @override
  Future<void> loginConfirmation() {
    return _$loginConfirmationAsyncAction.run(() => super.loginConfirmation());
  }

  late final _$loginYandexAsyncAction =
      AsyncAction('_AuthStateBase.loginYandex', context: context);

  @override
  Future<void> loginYandex() {
    return _$loginYandexAsyncAction.run(() => super.loginYandex());
  }

  late final _$loginVkAsyncAction =
      AsyncAction('_AuthStateBase.loginVk', context: context);

  @override
  Future<void> loginVk() {
    return _$loginVkAsyncAction.run(() => super.loginVk());
  }

  late final _$socialLoginConfirmationAsyncAction =
      AsyncAction('_AuthStateBase.socialLoginConfirmation', context: context);

  @override
  Future<void> socialLoginConfirmation(String token) {
    return _$socialLoginConfirmationAsyncAction
        .run(() => super.socialLoginConfirmation(token));
  }

  late final _$logoutAsyncAction =
      AsyncAction('_AuthStateBase.logout', context: context);

  @override
  Future<void> logout() {
    return _$logoutAsyncAction.run(() => super.logout());
  }

  late final _$clearAsyncAction =
      AsyncAction('_AuthStateBase.clear', context: context);

  @override
  Future<void> clear() {
    return _$clearAsyncAction.run(() => super.clear());
  }

  late final _$loadRetryDurationAsyncAction =
      AsyncAction('_AuthStateBase.loadRetryDuration', context: context);

  @override
  Future<void> loadRetryDuration() {
    return _$loadRetryDurationAsyncAction.run(() => super.loadRetryDuration());
  }

  late final _$_AuthStateBaseActionController =
      ActionController(name: '_AuthStateBase', context: context);

  @override
  void setPhone(String? input) {
    final _$actionInfo = _$_AuthStateBaseActionController.startAction(
        name: '_AuthStateBase.setPhone');
    try {
      return super.setPhone(input);
    } finally {
      _$_AuthStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _validPhone([InputCallback? input]) {
    final _$actionInfo = _$_AuthStateBaseActionController.startAction(
        name: '_AuthStateBase._validPhone');
    try {
      return super._validPhone(input);
    } finally {
      _$_AuthStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setVerifyCode(String? input) {
    final _$actionInfo = _$_AuthStateBaseActionController.startAction(
        name: '_AuthStateBase.setVerifyCode');
    try {
      return super.setVerifyCode(input);
    } finally {
      _$_AuthStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void _validVerifyCode([InputCallback? input]) {
    final _$actionInfo = _$_AuthStateBaseActionController.startAction(
        name: '_AuthStateBase._validVerifyCode');
    try {
      return super._validVerifyCode(input);
    } finally {
      _$_AuthStateBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
retryDuration: ${retryDuration},
phone: ${phone},
verifyCode: ${verifyCode},
yandexLoginUri: ${yandexLoginUri},
vkLoginUri: ${vkLoginUri},
loginStatus: ${loginStatus},
socialLoginStatus: ${socialLoginStatus},
confirmationStatus: ${confirmationStatus},
retryDurationStatus: ${retryDurationStatus},
canAuth: ${canAuth},
canAuthConfirmation: ${canAuthConfirmation}
    ''';
  }
}
