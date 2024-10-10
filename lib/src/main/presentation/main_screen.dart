import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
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

class _MainScreenState extends State<MainScreen> {
  late final SheltersState sheltersState = context.read();

  final List<MapObject<dynamic>> mapObjects = [];

  late final YandexMapController controller;

  @override
  void initState() {
    sheltersState.loadShelters();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ReactionBuilder(
      builder: (context) => reaction(
        (_) => sheltersState.visibleLoadStatus,
        (status) {
          if (status.isSuccess) {
            setState(() {
              mapObjects
                ..clear()
                ..addAll(sheltersState.visibleMapObjects);
            });
          }
        },
      ),
      child: Scaffold(
        body: Observer(
          builder: (context) {
            if (sheltersState.loadStatus.isSuccess) {
              return YandexMap(
                onMapCreated: (cr) async {
                  controller = cr;

                  await controller.toggleTrafficLayer(visible: false);

                  await controller.toggleUserLayer(visible: true);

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
                  final region = await controller.getFocusRegion();

                  await sheltersState.loadVisibleShelters(
                    topLeft: region.topLeft,
                    bottomRight: region.bottomRight,
                  );
                },
                mapObjects: mapObjects,
              );
            }

            return const Center(
              child: CircularProgressIndicator(),
            );
          },
        ),
      ),
    );
  }
}
