import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ShelterInfoBottomSheet extends StatelessWidget {
  const ShelterInfoBottomSheet({
    required this.shelter,
    required this.onBack,
    required this.onBuildRoute,
    super.key,
  });

  final Shelter shelter;

  final VoidCallback onBack;

  final VoidCallback onBuildRoute;

  static Future<void> show(
    BuildContext context, {
    required Shelter shelter,
    required VoidCallback onBack,
    required VoidCallback onBuildRoute,
  }) =>
      showModalBottomSheet(
        useSafeArea: true,
        barrierColor: Colors.black.withOpacity(0.15),
        backgroundColor: Colors.white,
        context: context,
        builder: (context) => ShelterInfoBottomSheet(
          shelter: shelter,
          onBack: onBack,
          onBuildRoute: onBuildRoute,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    final SettingsState settingsState = context.read();

    return PopScope(
      onPopInvokedWithResult: (canPop, res) async {
        onBack.call();
      },
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 16,
              left: 16,
              right: 16,
            ),
            child: Observer(
              builder: (context) {
                final isOfflineMode = settingsState.isOfflineMode;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      shelter.description,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      shelter.address,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      shelter.supplierName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    InkWell(
                      onTap: () {
                        final phone = shelter.supplierPhone;
                        if (phone.isNotEmpty) {
                          final phoneLink = 'tel:$phone';

                          launchUrlString(
                            phoneLink,
                            mode: LaunchMode.externalApplication,
                          );
                        }
                      },
                      child: Text(
                        shelter.supplierPhone,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blueColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (!isOfflineMode)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.only(bottom: 16),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            backgroundColor: AppColors.lightBlueColor,
                          ),
                          onPressed: onBuildRoute,
                          child: Text(loc.buildRoute),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
