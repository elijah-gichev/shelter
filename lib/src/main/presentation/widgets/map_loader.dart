import 'dart:async';

import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:flutter/material.dart';

class MapLoader extends StatefulWidget {
  const MapLoader({super.key});

  @override
  State<MapLoader> createState() => _MapLoaderState();
}

class _MapLoaderState extends State<MapLoader> {
  int ticks = 0;

  late final Timer _timer;

  late final loc = AppStrings.of(context);

  final _textStyle = const TextStyle(
    color: AppColors.textGreyColor,
    fontSize: 16,
    fontWeight: FontWeight.w800,
  );

  @override
  void initState() {
    _timer = Timer.periodic(
      const Duration(milliseconds: 500),
      (t) {
        setState(() {
          ticks += 1;
        });
      },
    );

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _timer.cancel();
  }

  String _getCurrentLoadingMessage() {
    if (ticks <= 3) {
      return loc.mapLoadingMessage1;
    } else if (ticks <= 6) {
      return loc.mapLoadingMessage2;
    } else {
      return loc.mapLoadingMessage3;
    }
  }

  TextSpan _buildDot(bool draw) {
    return TextSpan(
      text: '.',
      style: _textStyle.copyWith(color: draw ? AppColors.textGreyColor : Colors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    final countDots = ticks % 4;

    return RichText(
      text: TextSpan(
        text: _getCurrentLoadingMessage(),
        style: _textStyle,
        children: [
          _buildDot(countDots > 0),
          _buildDot(countDots > 1),
          _buildDot(countDots > 2),
        ],
      ),
      textAlign: TextAlign.justify,
    );
  }
}
