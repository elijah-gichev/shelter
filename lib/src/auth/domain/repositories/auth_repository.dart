import 'package:auth_api/auth_api.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthRepository {
  const AuthRepository(this.authApi);

  final AuthControllerApi authApi;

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
      final res = await authApi.validateToken1();
      final url = res.data!.first.url!;

      return SuccessResult(url);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<String>> vkAuthLogin() async {
    try {
      final res = await authApi.vkLogin();
      final url = res.data!.first.url!;

      return SuccessResult(url);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }
}
