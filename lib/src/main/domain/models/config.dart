class Config {
  const Config({
    required this.forceUpgradeVersion,
    required this.recommendUpgradeVersion,
    required this.supportBotLink,
    required this.licenseAggrementLink,
  });

  final String? forceUpgradeVersion;

  final String? recommendUpgradeVersion;

  final String? supportBotLink;

  final String? licenseAggrementLink;
}
