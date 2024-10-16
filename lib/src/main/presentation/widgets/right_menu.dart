import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/section_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';

class RightMenu extends StatefulWidget {
  const RightMenu({super.key});

  @override
  State<RightMenu> createState() => _RightMenuState();
}

class _RightMenuState extends State<RightMenu> {
  late final loc = AppStrings.of(context);

  late final SettingsState settingsState = context.read();

  Widget _buildToggleOffline() {
    return SectionContainer(
      backgroundColor: AppColors.greenColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Оффлайн режим',
                style: TextStyle(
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
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isOffline ? loc.on : loc.off,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                  Transform.scale(
                    scale: 0.8,
                    child: CupertinoSwitch(
                      value: isOffline,
                      onChanged: (value) async {
                        await settingsState.setIsOfflineMode(isOfflineMode: value);
                      },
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

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 50),
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.close),
                iconSize: 40,
              ),
            ),
            const SizedBox(height: 25),
            _buildToggleOffline(),
          ],
        ),
      ),
    );
  }
}
