import 'package:auto_route/auto_route.dart';
import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:belgorod_shelter/src/main/domain/states/shelters_state.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/shelter_info_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

mixin YandexMapMixin<T extends StatefulWidget> on State<T> {
  final _moduleIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.modularShelterIcon.path,
  );

  final _autoIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.entranceShelterIcon.path,
  );

  final _vaultIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.basementShelterIcon.path,
  );

  final _bunkerIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.bunkerShelterIcon.path,
  );

  final _meIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.meMapImage.path,
  );

  final _targetIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.targetMapImage.path,
  );

  bool _isInfoBottomSheetOpened = false;

  late final SheltersState sheltersState = context.read();

  PlacemarkMapObject shelterPlacemarkBuilder(Shelter shelter) {
    final image = switch (shelter.type) {
      ShelterType.module => _moduleIcon,
      ShelterType.auto => _autoIcon,
      ShelterType.vault => _vaultIcon,
      ShelterType.bunker => _bunkerIcon,
    };

    final targetPoint = Point(
      latitude: shelter.latitude,
      longitude: shelter.longitude,
    );

    return PlacemarkMapObject(
      mapId: MapObjectId('point ${shelter.hashCode}'),
      point: targetPoint,
      icon: PlacemarkIcon.single(
        PlacemarkIconStyle(
          image: image,
          scale: 1.5,
        ),
      ),
      opacity: 1,
      onTap: (mapObject, point) async {
        if (_isInfoBottomSheetOpened) {
          return;
        }

        _isInfoBottomSheetOpened = true;

        await ShelterInfoBottomSheet.show(
          context,
          shelter: shelter,
          onBack: () {
            setState(() {
              _isInfoBottomSheetOpened = false;
            });
          },
          onBuildRoute: (routeType) {
            sheltersState.buildRoute(
              fromPoint: sheltersState.currentPosition,
              toPoint: targetPoint,
              toAddress: shelter.address,
              routeType: routeType,
            );

            context.router.maybePop();
          },
        );
      },
    );
  }

  PlacemarkMapObject mePlacemarkBuilder(Point point) {
    return PlacemarkMapObject(
      mapId: const MapObjectId('me'),
      point: point,
      icon: PlacemarkIcon.single(
        PlacemarkIconStyle(
          image: _meIcon,
          scale: 1.5,
        ),
      ),
      opacity: 1,
    );
  }

  PlacemarkMapObject targetPlacemarkBuilder(Point point) {
    return PlacemarkMapObject(
      mapId: const MapObjectId('target'),
      point: point,
      icon: PlacemarkIcon.single(
        PlacemarkIconStyle(
          image: _targetIcon,
          scale: 1.5,
        ),
      ),
      opacity: 1,
    );
  }
}
