import 'package:belgorod_shelter/src/core/generated/l10n/helpers.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/input_value.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';

part 'auth_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class AuthState = _AuthStateBase with _$AuthState;

abstract class _AuthStateBase with Store {
  @observable
  InputValue<String?> _phone = const InputValue(null);

  @observable
  InputValue<String?> _verifyCode = const InputValue(null);

  @observable
  ExecuteStatus _authStatus = ExecuteStatus.undefined;

  @computed
  InputValue<String?> get phone => _phone;

  @computed
  InputValue<String?> get verifyCode => _verifyCode;

  @computed
  ExecuteStatus get authStatus => _authStatus;

  @computed
  bool get canSave => phone.isValid;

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
  Future<void> sendPhone(String? input) async {
    _authStatus = ExecuteStatus.loading;

    await Future.delayed(const Duration(seconds: 2));

    _authStatus = ExecuteStatus.success;
  }
}
