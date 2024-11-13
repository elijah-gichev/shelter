import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/domain/models/route_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RouteTypeTabs extends StatelessWidget {
  const RouteTypeTabs({
    required this.onTap,
    required this.activeRouteType,
    super.key,
  });

  final void Function(BuildRouteType) onTap;

  final BuildRouteType activeRouteType;

  Widget _buildRouteTypeItem({
    required String title,
    required String iconPath,
    required bool isActive,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: isActive ? AppColors.blueColor : Colors.white,
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconPath,
              colorFilter: ColorFilter.mode(
                isActive ? Colors.white : AppColors.blueColor,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 5),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                color: isActive ? Colors.white : AppColors.blueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppStrings.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: AppColors.greyColor,
      ),
      padding: const EdgeInsets.all(5),
      child: Row(
        children: [
          Flexible(
            child: GestureDetector(
              onTap: () => onTap(BuildRouteType.car),
              behavior: HitTestBehavior.translucent,
              child: _buildRouteTypeItem(
                title: loc.onCar,
                iconPath: AppAssets.svg.carIcon.path,
                isActive: activeRouteType == BuildRouteType.car,
              ),
            ),
          ),
          const SizedBox(width: 5),
          Flexible(
            child: GestureDetector(
              onTap: () => onTap(BuildRouteType.pedestrian),
              behavior: HitTestBehavior.translucent,
              child: _buildRouteTypeItem(
                title: loc.byWalk,
                iconPath: AppAssets.svg.walkIcon.path,
                isActive: activeRouteType == BuildRouteType.pedestrian,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
