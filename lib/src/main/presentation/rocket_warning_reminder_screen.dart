import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:flutter/material.dart';

@RoutePage()
class RocketWarningReminderScreen extends StatelessWidget {
  const RocketWarningReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: AppAssets.png.rocketWarningReminder.image(),
        ),
      ),
    );
  }
}
