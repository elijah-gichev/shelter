import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:belgorod_shelter/src/main/presentation/mixins/yandex_map_mixin.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/filter_bottom_sheet.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/map_button.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/map_loader.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/right_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:provider/provider.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with YandexMapMixin {
  late final SheltersState sheltersState = context.read();

  late final YandexMapController controller;

  @override
  void initState() {
    sheltersState.loadShelters(shelterPlacemarkBuilder);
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
            await sheltersState.reloadActiveShelters(shelterPlacemarkBuilder);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: const RightMenu(),
      body: Observer(
        builder: (context) {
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
                      );
                    }
                  },
                  mapObjects: sheltersState.placemarks,
                ),
                _buildButtons(context),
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
