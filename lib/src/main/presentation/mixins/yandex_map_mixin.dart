import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:belgorod_shelter/src/main/presentation/widgets/shelter_info_bottom_sheet.dart';
import 'package:flutter/material.dart';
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

  bool _isInfoBottomSheetOpened = false;

  PlacemarkMapObject shelterPlacemarkBuilder(Shelter shelter) {
    final image = switch (shelter.type) {
      ShelterType.module => _moduleIcon,
      ShelterType.auto => _autoIcon,
      ShelterType.vault => _vaultIcon,
    };

    return PlacemarkMapObject(
      mapId: MapObjectId('point ${shelter.hashCode}'),
      point: Point(
        latitude: shelter.latitude,
        longitude: shelter.longitude,
      ),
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
        );
      },
    );
  }
}
