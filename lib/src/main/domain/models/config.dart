import 'package:belgorod_shelter/src/main/domain/models/url_resource.dart';

class Config {
  const Config({
    required this.forceUpgradeVersion,
    required this.recommendUpgradeVersion,
    required this.urlResources,
  });

  final String? forceUpgradeVersion;

  final String? recommendUpgradeVersion;

  final List<UrlResource> urlResources;
}
