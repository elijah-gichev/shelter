import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:flutter/material.dart';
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

  late final YandexMapController controller;

  @override
  void initState() {
    sheltersState.loadShelters();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: YandexMap(
        onMapCreated: (cr) async {
          controller = cr;

          final position = await controller.getUserCameraPosition();

          await controller.moveCamera(
            CameraUpdate.newCameraPosition(
              const CameraPosition(target: Point(latitude: 50.595382, longitude: 36.587177)),
            ),
            animation: const MapAnimation(
              type: MapAnimationType.linear,
              duration: 0.3,
            ),
          );
        },
      ),
    );
  }
}
