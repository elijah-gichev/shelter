// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AuthState on _AuthStateBase, Store {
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
  Computed<ExecuteStatus>? _$authStatusComputed;

  @override
  ExecuteStatus get authStatus =>
      (_$authStatusComputed ??= Computed<ExecuteStatus>(() => super.authStatus,
              name: '_AuthStateBase.authStatus'))
          .value;
  Computed<bool>? _$canSaveComputed;

  @override
  bool get canSave => (_$canSaveComputed ??=
          Computed<bool>(() => super.canSave, name: '_AuthStateBase.canSave'))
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

  late final _$_authStatusAtom =
      Atom(name: '_AuthStateBase._authStatus', context: context);

  @override
  ExecuteStatus get _authStatus {
    _$_authStatusAtom.reportRead();
    return super._authStatus;
  }

  @override
  set _authStatus(ExecuteStatus value) {
    _$_authStatusAtom.reportWrite(value, super._authStatus, () {
      super._authStatus = value;
    });
  }

  late final _$sendPhoneAsyncAction =
      AsyncAction('_AuthStateBase.sendPhone', context: context);

  @override
  Future<void> sendPhone(String? input) {
    return _$sendPhoneAsyncAction.run(() => super.sendPhone(input));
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
phone: ${phone},
verifyCode: ${verifyCode},
authStatus: ${authStatus},
canSave: ${canSave}
    ''';
  }
}
