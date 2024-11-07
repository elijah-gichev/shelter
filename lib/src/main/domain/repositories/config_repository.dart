import 'package:auth_api/auth_api.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/main/data/extensions/parameters_dto_extensions.dart';
import 'package:belgorod_shelter/src/main/domain/models/config.dart';
import 'package:injectable/injectable.dart';

@singleton
class ConfigRepository {
  const ConfigRepository(
    this.authControllerApi,
  );

  final AuthControllerApi authControllerApi;

  Future<Result<Config>> getConfig() async {
    try {
      final parameters = await authControllerApi.getParameters();

      return SuccessResult(parameters.data!.toConfig());
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }
}
