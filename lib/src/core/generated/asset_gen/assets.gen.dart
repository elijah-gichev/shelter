/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsCaGen {
  const $AssetsCaGen();

  /// File path: assets/ca/lets-encrypt-r3.pem
  String get letsEncryptR3 => 'assets/ca/lets-encrypt-r3.pem';

  /// List of all assets
  List<String> get values => [letsEncryptR3];
}

class $AssetsPngGen {
  const $AssetsPngGen();

  /// File path: assets/png/basement_shelter_icon.png
  AssetGenImage get basementShelterIcon =>
      const AssetGenImage('assets/png/basement_shelter_icon.png');

  /// File path: assets/png/entrance_shelter_icon.png
  AssetGenImage get entranceShelterIcon =>
      const AssetGenImage('assets/png/entrance_shelter_icon.png');

  /// File path: assets/png/modular_shelter_icon.png
  AssetGenImage get modularShelterIcon =>
      const AssetGenImage('assets/png/modular_shelter_icon.png');

  /// File path: assets/png/onboarding1_img.png
  AssetGenImage get onboarding1Img =>
      const AssetGenImage('assets/png/onboarding1_img.png');

  /// File path: assets/png/onboarding2_img.png
  AssetGenImage get onboarding2Img =>
      const AssetGenImage('assets/png/onboarding2_img.png');

  /// File path: assets/png/onboarding3_img.png
  AssetGenImage get onboarding3Img =>
      const AssetGenImage('assets/png/onboarding3_img.png');

  /// File path: assets/png/onboarding4_img.png
  AssetGenImage get onboarding4Img =>
      const AssetGenImage('assets/png/onboarding4_img.png');

  /// File path: assets/png/shelter_icon.png
  AssetGenImage get shelterIcon =>
      const AssetGenImage('assets/png/shelter_icon.png');

  /// File path: assets/png/vk_icon.png
  AssetGenImage get vkIcon => const AssetGenImage('assets/png/vk_icon.png');

  /// File path: assets/png/yandex_icon.png
  AssetGenImage get yandexIcon =>
      const AssetGenImage('assets/png/yandex_icon.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        basementShelterIcon,
        entranceShelterIcon,
        modularShelterIcon,
        onboarding1Img,
        onboarding2Img,
        onboarding3Img,
        onboarding4Img,
        shelterIcon,
        vkIcon,
        yandexIcon
      ];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();
}

class AppAssets {
  AppAssets._();

  static const $AssetsCaGen ca = $AssetsCaGen();
  static const AssetGenImage launcherIcon =
      AssetGenImage('assets/launcher_icon.png');
  static const $AssetsPngGen png = $AssetsPngGen();
  static const AssetGenImage splashScreen =
      AssetGenImage('assets/splash_screen.png');
  static const $AssetsSvgGen svg = $AssetsSvgGen();
  static const AssetGenImage text = AssetGenImage('assets/text.png');

  /// List of all assets
  static List<AssetGenImage> get values => [launcherIcon, splashScreen, text];
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
