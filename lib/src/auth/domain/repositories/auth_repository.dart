import 'package:auth_api/auth_api.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:injectable/injectable.dart';
import 'package:messages_api/messages_api.dart';

@singleton
class AuthRepository {
  const AuthRepository(this.authApi, this.messageApi);

  final AuthControllerApi authApi;

  final MessageControllerApi messageApi;

  Future<Result<void>> loginPhone({
    required String phone,
  }) async {
    try {
      final res = await authApi.mobileLogin(mobile: phone);
      // ignore: unused_local_variable
      final data = res.data!;

      return SuccessResult.empty();
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<String>> verifyCode({
    required String phone,
    required String code,
  }) async {
    try {
      final res = await authApi.mobileConfirm(
        mobile: phone,
        secret: code,
      );
      final jwt = res.data!.token!;

      return SuccessResult(jwt);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<String>> yandexAuthLogin() async {
    try {
      final res = await authApi.getYandexLoginUrl();
      final url = res.data!.url!;

      return SuccessResult(url);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<String>> vkAuthLogin() async {
    try {
      final res = await authApi.getVkLoginUrl();
      final url = res.data!.url!;

      return SuccessResult(url);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<int>> getSmsInterval() async {
    try {
      final res = await messageApi.getSmsInterval();
      final value = res.data!.value!;

      final seconds = int.parse(value);

      return SuccessResult(seconds);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<EmptyResult> configurePush({
    required String fcmToken,
    required String authToken,
    required bool pushEnabled,
  }) async {
    try {
      final payload = FirebaseTokenBuilder()
        ..firebaseToken = fcmToken
        ..pushEnabled = pushEnabled;

      await authApi.configurePush(
        authorization: authToken,
        firebaseToken: payload.build(),
      );

      return SuccessResult.empty();
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<EmptyResult> logout({
    required String authToken,
  }) async {
    try {
      await authApi.logout(authorization: authToken);

      return SuccessResult.empty();
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }
}
