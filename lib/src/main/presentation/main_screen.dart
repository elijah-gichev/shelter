import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/main/presentation/mixins/yandex_map_mixin.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/build_route_bottom_sheet.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/filter_bottom_sheet.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/map_button.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/map_loader.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/right_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with YandexMapMixin {
  late final YandexMapController controller;

  late final loc = AppStrings.of(context);

  @override
  void initState() {
    sheltersState.init(
      shelterPlacemarkBuilder: shelterPlacemarkBuilder,
      mePlacemarkBuilder: mePlacemarkBuilder,
      targetPlacemarkBuilder: targetPlacemarkBuilder,
    );

    sheltersState.loadShelters();
    super.initState();
  }

  Widget _buildMenuButton(BuildContext context) {
    return MapButton(
      icon: AppAssets.png.menuIcon.image(
        width: 30,
        height: 30,
      ),
      onTap: () {
        Scaffold.of(context).openEndDrawer();
      },
    );
  }

  Widget _buildFilterButton() {
    return MapButton(
      icon: AppAssets.png.filterIcon.image(
        width: 30,
        height: 30,
      ),
      onTap: () {
        FilterBottomSheet.show(
          context,
          onBack: () async {
            await sheltersState.reloadActiveShelters();
          },
        );
      },
    );
  }

  Widget _buildButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 60,
        right: 16,
      ),
      child: Align(
        alignment: Alignment.topRight,
        child: Column(
          children: [
            _buildMenuButton(context),
            const SizedBox(height: 10),
            _buildFilterButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentRouteInfo() {
    const fromAddress = 'from address';
    const toAddress = 'to address';
    return Align(
      alignment: Alignment.bottomCenter,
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    loc.route,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  const Text(
                    '$fromAddress->',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  const Text(
                    toAddress,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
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
                      onPressed: sheltersState.clearRoute,
                      child: Text(
                        loc.resetRoute,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: AppColors.blueColor,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildRouteButton() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            backgroundColor: AppColors.lightBlueColor,
          ),
          onPressed: () {
            BuildRouteBottomSheet.show(context, onBuildRoute: () {});
          },
          child: Text(
            loc.buildRoute,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      endDrawer: const RightMenu(),
      body: Observer(
        builder: (context) {
          final hasRoute = sheltersState.hasRoute;
          if (sheltersState.loadStatus.isSuccess) {
            return Stack(
              children: [
                YandexMap(
                  onMapCreated: (cr) async {
                    controller = cr;

                    await controller.toggleTrafficLayer(visible: false);

                    await controller.toggleUserLayer(visible: false);

                    await controller.moveCamera(
                      CameraUpdate.newCameraPosition(
                        CameraPosition(target: sheltersState.cameraPoint, zoom: 15),
                      ),
                      animation: const MapAnimation(
                        type: MapAnimationType.linear,
                        duration: 0.3,
                      ),
                    );
                  },
                  onCameraPositionChanged: (cameraPosition, reason, finished) async {
                    if (finished) {
                      final region = await controller.getFocusRegion();

                      await sheltersState.loadVisibleShelters(
                        topLeft: region.topLeft,
                        bottomRight: region.bottomRight,
                        currentZoom: cameraPosition.zoom,
                      );
                    }
                  },
                  mapObjects: sheltersState.placemarks,
                ),
                _buildButtons(context),
                if (hasRoute) _buildCurrentRouteInfo() else _buildRouteButton(),
              ],
            );
          }

          return const Center(
            child: MapLoader(),
          );
        },
      ),
    );
  }
}
