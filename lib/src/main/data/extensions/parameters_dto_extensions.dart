import 'package:auth_api/auth_api.dart';
import 'package:belgorod_shelter/src/main/domain/models/config.dart';

extension ParametersDtoExtensions on ParametersDto {
  Config toConfig() {
    return Config(
      supportBotLink: supportBotUrl,
      recommendUpgradeVersion: softUpdateVer,
      forceUpgradeVersion: forceUpdateVer,
      licenseAggrementLink: licenseUrl,
    );
  }
}
