import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:flutter/material.dart';

class ExitDialog extends StatelessWidget {
  const ExitDialog({
    super.key,
  });

  static Future<bool?> show({
    required BuildContext context,
  }) =>
      showDialog<bool>(
        context: context,
        builder: (context) => const ExitDialog(),
      );

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              loc.areYouSureToExit,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: AppColors.greyColor,
                ),
                onPressed: () async {
                  await context.router.maybePop(true);
                },
                child: Text(
                  loc.yesExit,
                  style: const TextStyle(
                    color: AppColors.nearRouteRedColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.white,
                ),
                onPressed: () async {
                  await context.router.maybePop(false);
                },
                child: Text(
                  loc.cancel,
                  style: const TextStyle(
                    color: AppColors.blueColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
