import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/constants/api_constants.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:store_redirect/store_redirect.dart';
import 'package:url_launcher/url_launcher_string.dart';

class NeedUpdateDialog extends StatelessWidget {
  const NeedUpdateDialog({
    required this.isUpdateRequired,
    super.key,
  });

  final bool isUpdateRequired;

  static Future<void> show(BuildContext context, {required bool isUpdateRequired}) async {
    await showGeneralDialog<void>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, _, __) => NeedUpdateDialog(
        isUpdateRequired: isUpdateRequired,
      ),
    );
  }

  Future<void> _onUpdate() async {
    if (Platform.isAndroid) {
      await launchUrlString(
        ApiConstants.rustoreLink,
        mode: LaunchMode.externalApplication,
      );
    }

    if (Platform.isIOS) {
      const iosAppId = '6739543283';
      await StoreRedirect.redirect(iOSAppId: iosAppId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                top: 16,
                left: 16,
                right: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    loc.hasNewUpdate,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    isUpdateRequired ? loc.updateRequired : loc.updateRecommendation,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 20),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: AppColors.lightBlueColor,
                      ),
                      onPressed: _onUpdate,
                      child: Text(isUpdateRequired ? loc.goToUpdate : loc.toUpdate),
                    ),
                  ),
                  if (!isUpdateRequired)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(bottom: 20),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: AppColors.greyColor,
                        ),
                        onPressed: () {
                          context.router.popForced();
                        },
                        child: Text(
                          loc.updateLater,
                          style: const TextStyle(
                            color: AppColors.blueColor,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
