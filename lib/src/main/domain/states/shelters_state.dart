import 'dart:typed_data';
import 'dart:ui';

import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/shelters_repository.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

part 'shelters_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class SheltersState = _SheltersStateBase with _$SheltersState;

abstract class _SheltersStateBase with Store {
  _SheltersStateBase(this.sheltersRepository);

  final SheltersRepository sheltersRepository;

  // ignore: prefer_final_fields
  //ObservableList<Shelter> _shelters = ObservableList();

  @observable
  // ignore: prefer_final_fields
  ObservableList<MapObject<dynamic>> _mapObjects = ObservableList();

  @observable
  ExecuteStatus _loadStatus = ExecuteStatus.undefined;

  @computed
  List<MapObject<dynamic>> get mapObjects => _mapObjects;

  @computed
  ExecuteStatus get loadStatus => _loadStatus;

  final MapObjectId largeMapObjectId = const MapObjectId('large_clusterized_placemark_collection');

  @action
  Future<void> loadShelters() async {
    _loadStatus = ExecuteStatus.loading;

    final result = await sheltersRepository.getShelters();

    switch (result) {
      case SuccessResult(:final value):
        final cluster = ClusterizedPlacemarkCollection(
          mapId: largeMapObjectId,
          minZoom: 15,
          radius: 30,
          placemarks: value.map(_shelterToMapObject).toList(),
          onClusterAdded: (self, cluster) async {
            return cluster.copyWith(
              appearance: cluster.appearance.copyWith(
                opacity: 0.75,
                icon: PlacemarkIcon.single(
                  PlacemarkIconStyle(
                    image: BitmapDescriptor.fromBytes(await _buildClusterAppearance(cluster)),
                    scale: 1,
                  ),
                ),
              ),
            );
          },
        );

        _mapObjects.add(cluster);

        _loadStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _loadStatus = ExecuteStatus.failed;
        return;
    }
  }

  Future<Uint8List> _buildClusterAppearance(Cluster cluster) async {
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);
    const size = Size(200, 200);
    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;
    const radius = 60.0;

    final textPainter = TextPainter(
      text: TextSpan(
        text: cluster.size.toString(),
        style: const TextStyle(color: Colors.black, fontSize: 50),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout(minWidth: 0, maxWidth: size.width);

    final textOffset = Offset((size.width - textPainter.width) / 2, (size.height - textPainter.height) / 2);
    final circleOffset = Offset(size.height / 2, size.width / 2);

    canvas.drawCircle(circleOffset, radius, fillPaint);
    canvas.drawCircle(circleOffset, radius, strokePaint);
    textPainter.paint(canvas, textOffset);

    final image = await recorder.endRecording().toImage(size.width.toInt(), size.height.toInt());
    final pngBytes = await image.toByteData(format: ImageByteFormat.png);

    return pngBytes!.buffer.asUint8List();
  }

  PlacemarkMapObject _shelterToMapObject(Shelter shelter) {
    final icon = switch (shelter.type) {
      ShelterType.module => AppAssets.png.modularShelterIcon,
      ShelterType.auto => AppAssets.png.entranceShelterIcon,
      ShelterType.vault => AppAssets.png.basementShelterIcon,
    };

    return PlacemarkMapObject(
      mapId: MapObjectId('point ${shelter.hashCode}'),
      point: Point(
        latitude: shelter.latitude,
        longitude: shelter.longitude,
      ),
      icon: PlacemarkIcon.single(
        PlacemarkIconStyle(
          image: BitmapDescriptor.fromAssetImage(
            icon.path,
          ),
          scale: 3,
        ),
      ),
      opacity: 1,
    );
  }
}
