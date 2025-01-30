import 'package:auth_api/auth_api.dart';
import 'package:belgorod_shelter/src/main/domain/models/config.dart';
import 'package:belgorod_shelter/src/main/domain/models/url_resource.dart';

extension ParametersDtoExtensions on ParametersDto {
  Config toConfig() {
    return Config(
      recommendUpgradeVersion: softUpdateVer,
      forceUpgradeVersion: forceUpdateVer,
      urlResources: resources?.map((r) => r.toUrlResource()).toList() ?? [],
      showSocialAuth: authProvider ?? false,
    );
  }
}

extension ResourceDtoExtensions on ResourceDto {
  UrlResource toUrlResource() {
    return UrlResource(
      url: url,
      name: name,
      id: id,
    );
  }
}
