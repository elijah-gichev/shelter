import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/auth/domain/repositories/auth_repository.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/helpers.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/input_value.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/data/storage/fcm_storage.dart';
import 'package:belgorod_shelter/src/main/data/storage/settings_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'auth_state.g.dart';

final _phoneRegular = RegExp(r'^(?:\+7\d{10}|8\d{10}|7\d{10})');

const defaultRetryDuration = Duration(seconds: 300);

@singleton
// ignore: library_private_types_in_public_api
class AuthState = _AuthStateBase with _$AuthState;

abstract class _AuthStateBase with Store {
  _AuthStateBase({
    required this.authRepository,
    required this.tokenStorage,
    required this.settingsStorage,
    required this.fcmStorage,
  });

  final AuthRepository authRepository;

  final TokenStorage tokenStorage;

  final SettingsStorage settingsStorage;

  final FcmStorage fcmStorage;

  @observable
  InputValue<String?> _phone = const InputValue(null);

  @observable
  InputValue<String?> _verifyCode = const InputValue(null);

  @observable
  Uri? _yandexLoginUri;

  @observable
  Uri? _vkLoginUri;

  @observable
  ExecuteStatus _loginStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _socialLoginStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _confirmationStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _retryDurationStatus = ExecuteStatus.undefined;

  @observable
  Duration _retryDuration = defaultRetryDuration;

  @computed
  Duration get retryDuration => _retryDuration;

  @computed
  InputValue<String?> get phone => _phone;

  @computed
  InputValue<String?> get verifyCode => _verifyCode;

  @computed
  Uri? get yandexLoginUri => _yandexLoginUri;

  @computed
  Uri? get vkLoginUri => _vkLoginUri;

  @computed
  ExecuteStatus get loginStatus => _loginStatus;

  @computed
  ExecuteStatus get socialLoginStatus => _socialLoginStatus;

  @computed
  ExecuteStatus get confirmationStatus => _confirmationStatus;

  @computed
  ExecuteStatus get retryDurationStatus => _retryDurationStatus;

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
        if (inp == null || length == 0) {
          return localizedString((s) => s.requiredField);
        }

        final phone = Utils.normalizePhone(inp);
        const phoneSize = 11;

        if (phone.length == phoneSize && !_phoneRegular.hasMatch(phone)) {
          return localizedString((s) => s.incorrectPhone);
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

    final digitsOnlyPhone = Utils.normalizePhone(phone);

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

    final phone = _phone.value;
    final code = _verifyCode.value;

    if (!canAuthConfirmation || phone == null || code == null) {
      _confirmationStatus = ExecuteStatus.undefined;
      return;
    }

    final digitsOnlyPhone = Utils.normalizePhone(phone);

    final result = await authRepository.verifyCode(
      phone: digitsOnlyPhone,
      code: code,
    );

    switch (result) {
      case SuccessResult(:final value):
        await tokenStorage.updateJWT(jwtToken: value);
        await settingsStorage.setPhone(phone: digitsOnlyPhone);
        await _sendFcmToken();
        _confirmationStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _verifyCode = _verifyCode.copyWith(
          cause: () {
            return localizedString((s) => s.incorrectCode);
          },
        );
        _confirmationStatus = ExecuteStatus.failed;
        return;
    }
  }

  @action
  Future<void> loginYandex() async {
    _socialLoginStatus = ExecuteStatus.loading;

    final result = await authRepository.yandexAuthLogin();

    switch (result) {
      case SuccessResult(:final value):
        final uri = Uri.tryParse(value.trim());

        if (uri != null) {
          _yandexLoginUri = uri;
          _socialLoginStatus = ExecuteStatus.success;
        } else {
          _socialLoginStatus = ExecuteStatus.failed;
        }

        return;
      case FailedResult():
        _socialLoginStatus = ExecuteStatus.failed;
        return;
    }
  }

  @action
  Future<void> loginVk() async {
    _socialLoginStatus = ExecuteStatus.loading;

    final result = await authRepository.vkAuthLogin();

    switch (result) {
      case SuccessResult(:final value):
        final uri = Uri.tryParse(value.trim());

        if (uri != null) {
          _vkLoginUri = uri;
          _socialLoginStatus = ExecuteStatus.success;
        } else {
          _socialLoginStatus = ExecuteStatus.failed;
        }

        return;
      case FailedResult():
        _socialLoginStatus = ExecuteStatus.failed;
        return;
    }
  }

  @action
  Future<void> socialLoginConfirmation(String token) async {
    _confirmationStatus = ExecuteStatus.loading;
    await tokenStorage.updateJWT(jwtToken: token);
    await _sendFcmToken();

    final phone = Utils.getPhoneFromJwt(token);
    if (phone != null) {
      final digitsOnlyPhone = Utils.normalizePhone(phone);
      await settingsStorage.setPhone(phone: digitsOnlyPhone);
    }

    _confirmationStatus = ExecuteStatus.success;
  }

  Future<void> _sendFcmToken() async {
    final fcmToken = await fcmStorage.getToken();
    final authToken = tokenStorage.getJWT();

    if (fcmToken == null || authToken == null) {
      return;
    }

    await authRepository.configurePush(
      fcmToken: fcmToken,
      authToken: authToken,
      pushEnabled: true,
    );
  }

  @action
  Future<void> logout() async {
    await tokenStorage.clear();
    await settingsStorage.clear();
    await clear();

    final authToken = tokenStorage.getJWT();
    if (authToken == null) {
      return;
    }
    await authRepository.logout(authToken: authToken);
  }

  @action
  Future<void> clear() async {
    _phone = const InputValue(null);
    _verifyCode = const InputValue(null);
    _loginStatus = ExecuteStatus.undefined;
    _confirmationStatus = ExecuteStatus.undefined;
    _socialLoginStatus = ExecuteStatus.undefined;

    _yandexLoginUri = null;
    _vkLoginUri = null;
  }

  @action
  Future<void> loadRetryDuration() async {
    _retryDurationStatus = ExecuteStatus.loading;

    final result = await authRepository.getSmsInterval();

    switch (result) {
      case SuccessResult(:final value):
        _retryDuration = Duration(seconds: value);
        _retryDurationStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _retryDurationStatus = ExecuteStatus.failed;
        return;
    }
  }
}
