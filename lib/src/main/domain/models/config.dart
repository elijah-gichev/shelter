import 'package:belgorod_shelter/src/main/domain/models/url_resource.dart';

class Config {
  const Config({
    required this.forceUpgradeVersion,
    required this.recommendUpgradeVersion,
    required this.urlResources,
    required this.showSocialAuth,
  });

  final String? forceUpgradeVersion;

  final String? recommendUpgradeVersion;

  final List<UrlResource> urlResources;

  final bool showSocialAuth;
}
