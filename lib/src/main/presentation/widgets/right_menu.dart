import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/auth/domain/states/auth_state.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/navigation/app_router.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/exit_dialog.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/section_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

class RightMenu extends StatefulWidget {
  const RightMenu({super.key});

  @override
  State<RightMenu> createState() => _RightMenuState();
}

class _RightMenuState extends State<RightMenu> {
  late final loc = AppStrings.of(context);

  late final SettingsState settingsState = context.read();

  late final AuthState authState = context.read();

  Widget _buildToggleOffline() {
    return SectionContainer(
      backgroundColor: AppColors.redColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                loc.offlineMode,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              AppAssets.svg.notificationIcon.svg(),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            loc.buildRouteNotAvailable,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            loc.notificationsNotAvailable,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildRocketWarning() {
    return SectionContainer(
      backgroundColor: AppColors.greenColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                loc.notificationAboutRocketWarning,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              AppAssets.svg.notificationIcon.svg(),
            ],
          ),
          const SizedBox(height: 50),
          Observer(
            builder: (context) {
              final isOffline = settingsState.isOfflineMode;
              final isOn = settingsState.isNotificationOn;
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isOn ? loc.on : loc.off,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  Transform.scale(
                    scale: 0.8,
                    child: CupertinoSwitch(
                      value: isOn,
                      onChanged: isOffline ? null : settingsState.switchNotificationOn,
                      activeColor: Colors.white,
                      trackColor: Colors.white,
                      thumbColor: AppColors.greenColor,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRocketWarningReminder() {
    return SectionContainer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              context.router.push(const RocketWarningReminderRoute());
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  loc.reminderAboutRocketWarning,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.greenColor,
                    height: 1.2,
                  ),
                ),
                AppAssets.png.notificationDangerImg.image(
                  height: 35,
                  width: 35,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildWriteToSupport() {
    final tgSupportLink = context.read<SettingsState>().supportBotLink;
    return SectionContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              if (tgSupportLink != null) {
                launchUrlString(
                  tgSupportLink,
                  mode: LaunchMode.externalApplication,
                );
              }
            },
            child: Text(
              loc.writeToSupport,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.blueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLicenseAggrement() {
    final licenseAggrementLink = context.read<SettingsState>().policyLinks?.licenseAggrementLink;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            if (licenseAggrementLink != null) {
              launchUrlString(
                licenseAggrementLink,
                mode: LaunchMode.externalApplication,
              );
            }
          },
          child: Text(
            loc.licenseAgreement,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.blueColor,
              height: 1,
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildTermsProcessingPersonalData() {
    final termsOfUseLink = context.read<SettingsState>().policyLinks?.termsOfUseLink;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            if (termsOfUseLink != null) {
              launchUrlString(
                termsOfUseLink,
                mode: LaunchMode.externalApplication,
              );
            }
          },
          child: Text(
            loc.termsProcessingPersonalData,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.blueColor,
              height: 1.3,
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildAccountInfo() {
    return Observer(
      builder: (context) {
        String? phone = settingsState.phone;

        if (phone != null) {
          phone = Utils.toBeatifulPhone(phone);
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              loc.yourAccount,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              phone ?? '',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
                height: 1,
              ),
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget _buildExitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: AppColors.greyColor,
        ),
        onPressed: () async {
          final res = await ExitDialog.show(context: context);

          if (res == true) {
            await authState.logout();

            if (mounted) {
              final pageCount = context.router.pageCount;
              if (pageCount > 1) {
                context.router.popUntilRoot();
              } else {
                await context.router.navigate(const MainRoute());
              }
            }
          }
        },
        child: Text(
          loc.exit,
          style: const TextStyle(
            color: AppColors.nearRouteRedColor,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        final isOfflineMode = settingsState.isOfflineMode;

        final hasScroll = isOfflineMode;

        final body = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 10),
              child: Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.close),
                  iconSize: 40,
                ),
              ),
            ),
            if (isOfflineMode)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildToggleOffline(),
              ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildRocketWarning(),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildRocketWarningReminder(),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildWriteToSupport(),
            ),
            _buildLicenseAggrement(),
            _buildTermsProcessingPersonalData(),
            if (!hasScroll) const Spacer(),
            Align(
              alignment: Alignment.bottomCenter,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildAccountInfo(),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildExitButton(),
                  ),
                ],
              ),
            ),
          ],
        );

        return Drawer(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: hasScroll
                ? SingleChildScrollView(
                    child: body,
                  )
                : body,
          ),
        );
      },
    );
  }
}
