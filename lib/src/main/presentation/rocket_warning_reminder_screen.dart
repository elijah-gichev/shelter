import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

@RoutePage()
class RocketWarningReminderScreen extends StatelessWidget {
  const RocketWarningReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: PhotoView(
            backgroundDecoration: const BoxDecoration(
              color: Colors.white,
            ),
            minScale: 0.5,
            initialScale: 0.5,
            imageProvider: AppAssets.png.rocketWarningReminder.provider(),
          ),
        ),
      ),
    );
  }
}
