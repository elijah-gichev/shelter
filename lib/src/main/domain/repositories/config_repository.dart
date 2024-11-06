import 'dart:math' as math;

import 'package:auth_api/auth_api.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/main/domain/models/config.dart';
import 'package:belgorod_shelter/src/main/domain/models/policy_links.dart';
import 'package:injectable/injectable.dart';

@singleton
class ConfigRepository {
  const ConfigRepository(
    this.authControllerApi,
  );

  final AuthControllerApi authControllerApi;

  Future<Result<Config>> getNeedUpdate(String fullVersion) async {
    try {
      final forceUpdateVersionRes = await authControllerApi.getForceUpdateVersion();

      final softUpdateVersionRes = await authControllerApi.getSoftUpdateVersion();

      final forceUpdateVersion = forceUpdateVersionRes.data!.url!;

      final softUpdateVersion = softUpdateVersionRes.data!.url!;

      final forceUpgrade = _compareVersions(fullVersion, forceUpdateVersion) < 0;

      final recommendUpgrade = _compareVersions(fullVersion, softUpdateVersion) < 0;

      final result = Config(forceUpgrade: forceUpgrade, recommendUpgrade: recommendUpgrade);

      return SuccessResult(result);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<String>> getSupportBotLink() async {
    try {
      final supportBotLinkRes = await authControllerApi.getSupportBot();

      final supportBotLink = supportBotLinkRes.data!.url!;

      return SuccessResult(supportBotLink);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  Future<Result<PolicyLinks>> getPolicyLinks() async {
    try {
      // final supportBotLinkRes = await authControllerApi.getSupportBot();

      // final supportBotLink = supportBotLinkRes.data!.url!;

      const policyLinks = PolicyLinks(
        licenseAggrementLink: 'tg.com',
        termsOfUseLink: 'tg.com',
      );

      return SuccessResult(policyLinks);
    } catch (e, s) {
      return FailedResult(e, stackTrace: s);
    }
  }

  int _compareVersions(String version1, String version2) {
    final List<int> version1Parts = version1.split('.').map(int.parse).toList();
    final List<int> version2Parts = version2.split('.').map(int.parse).toList();

    final int minLength = math.min(version1Parts.length, version2Parts.length);
    for (int i = 0; i < minLength; i++) {
      if (version1Parts[i] < version2Parts[i]) {
        return -1;
      } else if (version1Parts[i] > version2Parts[i]) {
        return 1;
      }
    }

    if (version1Parts.length < version2Parts.length) {
      return -1;
    } else if (version1Parts.length > version2Parts.length) {
      return 1;
    }

    return 0;
  }
}
