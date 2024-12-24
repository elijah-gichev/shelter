import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/alert/domain/states/alert_state.dart';
import 'package:belgorod_shelter/src/alert/presentation/danger_dialog.dart';
import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/generated/l10n/app_strings.dart';
import 'package:belgorod_shelter/src/core/utils/snackbar.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/domain/states/fill_address_state.dart';
import 'package:belgorod_shelter/src/main/domain/states/settings_state.dart';
import 'package:belgorod_shelter/src/main/presentation/mixins/yandex_map_mixin.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/build_route_bottom_sheet.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/current_route_info.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/filter_bottom_sheet.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/map_button.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/map_loader.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/right_menu.dart';
import 'package:belgorod_shelter/src/update/presentation/need_update_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import 'package:provider/provider.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with YandexMapMixin {
  late final YandexMapController controller;

  late final SettingsState settingsState = context.read();

  late final FillAddressState fillAddressState = context.read();

  late final AlertState alertState = context.read();

  late final AppLifecycleListener _listener;

  late final loc = AppStrings.of(context);

  @override
  void initState() {
    sheltersState
      ..init(
        shelterPlacemarkBuilder: shelterPlacemarkBuilder,
        targetPlacemarkBuilder: targetPlacemarkBuilder,
        mePlacemarkBuilder: mePlacemarkBuilder,
      )
      ..loadShelters();

    fillAddressState.init();

    alertState.updateAlertStatus();

    Utils.checkNeedUpdate(
      context: context,
      forceUpgrade: settingsState.forceUpgrade,
      recommendUpgrade: settingsState.recommendUpgrade,
    );

    _listener = AppLifecycleListener(
      onResume: alertState.updateAlertStatus,
    );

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

  Widget _buildDangerStatusButton() {
    final status = alertState.dangerStatus;
    final dangers = alertState.dangers;
    return GestureDetector(
      onTap: () {
        DangerDialog.show(
          context: context,
          dangerStatus: status,
          dangers: dangers,
        );
      },
      child: Image.asset(
        status.iconPath(),
        width: 60,
        height: 60,
      ),
    );
  }

  Widget _buildLocationButton() {
    return GestureDetector(
      onLongPress: () async {
        await NeedUpdateDialog.show(context, isUpdateRequired: false);
      },
      child: MapButton(
        icon: AppAssets.png.addressGeoIcon.image(
          width: 30,
          height: 30,
        ),
        onTap: () async {
          await sheltersState.updateGeoLocation();

          await _updateCameraPosition();
        },
      ),
    );
  }

  Widget _buildButtons(BuildContext context) {
    final isOfflineMode = settingsState.isOfflineMode;
    final dangerStatusSuccess = alertState.loadStatus.isSuccess;

    return Padding(
      padding: const EdgeInsets.only(
        top: 60,
        right: 16,
      ),
      child: Align(
        alignment: Alignment.topRight,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildMenuButton(context),
            ),
            if (!isOfflineMode && dangerStatusSuccess)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildDangerStatusButton(),
              ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildFilterButton(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 100,
        right: 16,
      ),
      child: Align(
        alignment: Alignment.bottomRight,
        child: _buildLocationButton(),
      ),
    );
  }

  Widget _buildRouteButton() {
    final safeAreaBottomPaddng = MediaQuery.of(context).viewPadding.bottom;
    return SafeArea(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.only(left: 16, right: 16, bottom: safeAreaBottomPaddng > 0 ? 0 : 30),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: AppColors.lightBlueColor,
            ),
            onPressed: () {
              BuildRouteBottomSheet.show(
                context,
                onFinishBuildRoute: _updateCameraPosition,
                onStartBuildRoute: sheltersState.setCurrentPosition,
              );
            },
            child: Text(
              loc.buildRoute,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentPlacemark() {
    return Center(
      child: AppAssets.png.meMapImage.image(scale: 1.5),
    );
  }

  Future<void> _updateCameraPosition([Point? point]) async {
    await controller.moveCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: point ?? sheltersState.currentPosition, zoom: 15),
      ),
      animation: const MapAnimation(
        type: MapAnimationType.linear,
        duration: 0.3,
      ),
    );
  }

  Point _getCenterPoint({
    required Point topLeft,
    required Point bottomRight,
  }) {
    return Point(
      latitude: (topLeft.latitude + bottomRight.latitude) / 2,
      longitude: (topLeft.longitude + bottomRight.longitude) / 2,
    );
  }

  @override
  void dispose() {
    sheltersState.clearRoute();
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ReactionBuilder(
      builder: (context) => reaction(
        (_) => sheltersState.visibleLoadStatus,
        (status) {
          if (status.isFailed) {
            showSnackBar(
              title: loc.somethingWentWrong,
              context: context,
              backgroundColor: Colors.red[300]!,
            );
          }
        },
      ),
      child: PopScope(
        canPop: false,
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          endDrawer: const RightMenu(),
          body: Observer(
            builder: (context) {
              final hasRoute = sheltersState.hasRoute;

              final isOfflineMode = settingsState.isOfflineMode;

              final loadStatus = sheltersState.loadStatus;

              if (loadStatus.isSuccess) {
                return Stack(
                  children: [
                    YandexMap(
                      onMapCreated: (cr) async {
                        controller = cr;

                        await controller.toggleTrafficLayer(visible: false);

                        await controller.toggleUserLayer(visible: false);

                        await _updateCameraPosition();
                      },
                      onCameraPositionChanged: (cameraPosition, reason, finished) async {
                        if (finished) {
                          final region = await controller.getFocusRegion();

                          final center = _getCenterPoint(
                            topLeft: region.topLeft,
                            bottomRight: region.bottomRight,
                          );

                          await fillAddressState.loadFromAddress(center);

                          await sheltersState.setCurrentPosition(center);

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
                    _buildBottomButtons(context),
                    if (!hasRoute) _buildCurrentPlacemark(),
                    if (!isOfflineMode)
                      if (hasRoute) const CurrentRouteInfo() else _buildRouteButton(),
                  ],
                );
              }

              if (loadStatus.isFailed) {
                return Center(
                  child: Text(
                    loc.serverNotAvailable,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textGreyColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                );
              }

              return const Center(
                child: MapLoader(),
              );
            },
          ),
        ),
      ),
    );
  }
}
