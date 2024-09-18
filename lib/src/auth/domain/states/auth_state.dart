import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/auth/domain/repositories/auth_repository.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/helpers.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/input_value.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'auth_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class AuthState = _AuthStateBase with _$AuthState;

abstract class _AuthStateBase with Store {
  _AuthStateBase({
    required this.authRepository,
    required this.tokenStorage,
  });

  final AuthRepository authRepository;

  final TokenStorage tokenStorage;

  @observable
  InputValue<String?> _phone = const InputValue(null);

  @observable
  InputValue<String?> _verifyCode = const InputValue(null);

  @observable
  ExecuteStatus _loginStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _confirmationStatus = ExecuteStatus.undefined;

  @computed
  InputValue<String?> get phone => _phone;

  @computed
  InputValue<String?> get verifyCode => _verifyCode;

  @computed
  ExecuteStatus get loginStatus => _loginStatus;

  @computed
  ExecuteStatus get confirmationStatus => _confirmationStatus;

  @computed
  bool get canAuth => phone.isValid;

  @computed
  bool get canAuthConfirmation => verifyCode.isValid;

  @action
  void setPhone(String? input) {
    if (_phone.input == input) {
      return;
    }

    _validPhone(() => input);
  }

  @action
  void _validPhone([InputCallback? input]) {
    final inp = input?.call() ?? _phone.input;

    _phone = _phone.copyWith(
      input: inp,
      value: () => inp,
      cause: () {
        final length = inp?.length;
        if (length == null || length == 0) {
          return localizedString((s) => s.requiredField);
        }

        return null;
      },
    );
  }

  @action
  void setVerifyCode(String? input) {
    if (_verifyCode.input == input) {
      return;
    }

    _validVerifyCode(() => input);
  }

  @action
  void _validVerifyCode([InputCallback? input]) {
    final inp = input?.call() ?? _verifyCode.input;

    _verifyCode = _verifyCode.copyWith(
      input: inp,
      value: () => inp,
      cause: () {
        final length = inp?.length;
        if (length != 4) {
          return localizedString((s) => s.requiredField);
        }

        return null;
      },
    );
  }

  @action
  Future<void> login() async {
    _loginStatus = ExecuteStatus.loading;

    _validPhone();

    final phone = _phone.value;

    if (!canAuth || phone == null) {
      return;
    }

    final digitsOnlyPhone = _normalizePhone(phone);

    final result = await authRepository.loginPhone(phone: digitsOnlyPhone);

    switch (result) {
      case SuccessResult():
        _loginStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _loginStatus = ExecuteStatus.failed;
        return;
    }
  }

  @action
  Future<void> loginConfirmation() async {
    _confirmationStatus = ExecuteStatus.loading;

    //_validVerifyCode();

    final phone = _phone.value;
    final code = _verifyCode.value;

    if (!canAuthConfirmation || phone == null || code == null) {
      return;
    }

    final digitsOnlyPhone = _normalizePhone(phone);

    final result = await authRepository.verifyCode(
      phone: digitsOnlyPhone,
      code: code,
    );

    switch (result) {
      case SuccessResult():
        await tokenStorage.updateJWT(jwtToken: result.value);
        _confirmationStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _confirmationStatus = ExecuteStatus.failed;
        return;
    }
  }

  @action
  Future<void> loginYandex(String code) async {
    _loginStatus = ExecuteStatus.loading;

    final result = await authRepository.yandexAuthLogin();

    switch (result) {
      case SuccessResult():
        _loginStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _loginStatus = ExecuteStatus.failed;
        return;
    }
  }

  String _normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'\D'), '');
  }
}
