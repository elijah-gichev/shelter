import 'dart:typed_data';
import 'dart:ui';

import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/geo_repository.dart';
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
  _SheltersStateBase(
    this.sheltersRepository,
    this.geoRepository,
  );

  final SheltersRepository sheltersRepository;

  final GeoRepository geoRepository;

  @observable
  // ignore: prefer_final_fields
  ObservableList<Shelter> _shelters = ObservableList();

  @observable
  ObservableList<MapObject<dynamic>> _visibleMapObjects = ObservableList();

  @observable
  ExecuteStatus _loadStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _visibleLoadStatus = ExecuteStatus.undefined;

  @computed
  List<Shelter> get shelters => _shelters;

  @computed
  List<MapObject<dynamic>> get visibleMapObjects => _visibleMapObjects;

  @computed
  ExecuteStatus get loadStatus => _loadStatus;

  @computed
  ExecuteStatus get visibleLoadStatus => _visibleLoadStatus;

  @computed
  Point get cameraPoint {
    final userPoint = geoRepository.currentPoint;

    if (userPoint != null) {
      final isBeyondBelgorod = Utils.isBeyondBelgorodRadius(point: userPoint);
      return isBeyondBelgorod ? Utils.belgorodCenter : userPoint;
    } else {
      return Utils.belgorodCenter;
    }
  }

  final MapObjectId largeMapObjectId = const MapObjectId('large_clusterized_placemark_collection');

  @action
  Future<void> loadShelters() async {
    _loadStatus = ExecuteStatus.loading;

    final result = await sheltersRepository.getShelters();

    switch (result) {
      case SuccessResult(:final value):
        _shelters.addAll(value);

        _loadStatus = ExecuteStatus.success;
        return;
      case FailedResult():
        _loadStatus = ExecuteStatus.failed;
        return;
    }
  }

  @action
  Future<void> loadVisibleShelters({
    required Point topLeft,
    required Point bottomRight,
  }) async {
    if (_visibleLoadStatus.isLoading) {
      return;
    }

    _visibleLoadStatus = ExecuteStatus.loading;

    final placemarks = shelters
        .where(
          (s) => _isPointInRegion(
            point: Point(latitude: s.latitude, longitude: s.longitude),
            topLeft: topLeft,
            bottomRight: bottomRight,
          ),
        )
        .map(_shelterToMapObject);

    final cluster = ClusterizedPlacemarkCollection(
      mapId: largeMapObjectId,
      minZoom: 15,
      radius: 60,
      placemarks: placemarks.toList(),
      onClusterAdded: (self, cluster) async {
        return cluster.copyWith(
          appearance: cluster.appearance.copyWith(
            opacity: 0.75,
            icon: PlacemarkIcon.single(
              PlacemarkIconStyle(
                image: BitmapDescriptor.fromBytes(await _buildClusterAppearance(cluster)),
                scale: 0.7,
              ),
            ),
          ),
        );
      },
    );

    _visibleMapObjects
      ..clear()
      ..add(cluster);

    await Future.delayed(const Duration(milliseconds: 300));

    _visibleLoadStatus = ExecuteStatus.success;
  }

  bool _isPointInRegion({
    required Point point,
    required Point topLeft,
    required Point bottomRight,
  }) {
    final inLat = (point.latitude < topLeft.latitude && point.latitude > bottomRight.latitude) || (point.latitude > topLeft.latitude && point.latitude < bottomRight.latitude);
    final inLng = (point.longitude < topLeft.longitude && point.longitude > bottomRight.longitude) || (point.longitude > topLeft.longitude && point.longitude < bottomRight.longitude);
    if (inLat && inLng) {
      return true;
    }

    return false;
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
          scale: 1.5,
        ),
      ),
      opacity: 1,
    );
  }
}
