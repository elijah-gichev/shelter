import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({required this.onBack, super.key});

  final VoidCallback onBack;

  static void show(
    BuildContext context, {
    required VoidCallback onBack,
  }) {
    showModalBottomSheet(
      useSafeArea: true,
      barrierColor: Colors.black.withOpacity(0.15),
      backgroundColor: Colors.transparent,
      context: context,
      builder: (context) => FilterBottomSheet(onBack: onBack),
    );
  }

  Widget _buildFilterItem({
    required Widget icon,
    required String title,
    required bool currentValue,
    required ValueChanged<bool> onChange,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 5),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: AppColors.textBlueColor,
            ),
          ),
          const Spacer(),
          Transform.scale(
            scale: 0.8,
            child: CupertinoSwitch(
              value: currentValue,
              onChanged: onChange,
              activeColor: AppColors.greyColor,
              trackColor: AppColors.greyColor,
              thumbColor: AppColors.greenColor,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    final state = context.read<SheltersState>();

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
        child: Padding(
          padding: const EdgeInsets.only(
            top: 16,
            left: 16,
            right: 16,
          ),
          child: Observer(
            builder: (context) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildFilterItem(
                    icon: AppAssets.png.modularShelterIcon.image(
                      width: 35,
                      height: 35,
                    ),
                    title: loc.modularShelter,
                    currentValue: state.activeShelterTypes.contains(ShelterType.module),
                    onChange: (value) => state.toggleFilterShelterType(
                      shelterType: ShelterType.module,
                      isOn: value,
                    ),
                  ),
                  const Divider(
                    color: AppColors.greyColor,
                  ),
                  _buildFilterItem(
                    icon: AppAssets.png.bunkerShelterIcon.image(
                      width: 35,
                      height: 35,
                    ),
                    title: loc.bunkerShelter,
                    currentValue: state.activeShelterTypes.contains(ShelterType.bunker),
                    onChange: (value) => state.toggleFilterShelterType(
                      shelterType: ShelterType.bunker,
                      isOn: value,
                    ),
                  ),
                  const Divider(
                    color: AppColors.greyColor,
                  ),
                  _buildFilterItem(
                    icon: AppAssets.png.entranceShelterIcon.image(
                      width: 35,
                      height: 35,
                    ),
                    title: loc.entranceShelter,
                    currentValue: state.activeShelterTypes.contains(ShelterType.auto),
                    onChange: (value) => state.toggleFilterShelterType(
                      shelterType: ShelterType.auto,
                      isOn: value,
                    ),
                  ),
                  const Divider(
                    color: AppColors.greyColor,
                  ),
                  _buildFilterItem(
                    icon: AppAssets.png.basementShelterIcon.image(
                      width: 35,
                      height: 35,
                    ),
                    title: loc.basementShelter,
                    currentValue: state.activeShelterTypes.contains(ShelterType.vault),
                    onChange: (value) => state.toggleFilterShelterType(
                      shelterType: ShelterType.vault,
                      isOn: value,
                    ),
                  ),
                  const Divider(
                    color: AppColors.greyColor,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
