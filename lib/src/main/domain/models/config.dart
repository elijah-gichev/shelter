class Config {
  const Config({
    required this.forceUpgrade,
    required this.recommendUpgrade,
  });

  final bool forceUpgrade;

  final bool recommendUpgrade;
}
