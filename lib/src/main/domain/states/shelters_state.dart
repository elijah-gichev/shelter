import 'dart:typed_data';
import 'dart:ui';

import 'package:belgorod_shelter/src/core/generated/asset_gen/assets.gen.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/data/services/connection_service.dart';
import 'package:belgorod_shelter/src/main/data/storage/settings_storage.dart';
import 'package:belgorod_shelter/src/main/data/storage/shelters_storage.dart';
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
    this.sheltersStorage,
    this.settingsStorage,
    this.connectionService,
  );

  final SheltersRepository sheltersRepository;

  final GeoRepository geoRepository;

  final SheltersStorage sheltersStorage;

  final SettingsStorage settingsStorage;

  final ConnectionService connectionService;

  @observable
  // ignore: prefer_final_fields
  ObservableList<Shelter> _shelters = ObservableList();

  @observable
  // ignore: prefer_final_fields
  ObservableList<PlacemarkMapObject> _shelterPlacemarks = ObservableList();

  @observable
  // ignore: prefer_final_fields
  ObservableSet<PlacemarkMapObject> _visibleShelterPlacemarks = ObservableSet();

  @observable
  ClusterizedPlacemarkCollection? _cluster;

  @observable
  ExecuteStatus _loadStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _visibleLoadStatus = ExecuteStatus.undefined;

  @observable
  // ignore: prefer_final_fields
  ObservableSet<ShelterType> _activeShelterTypes = ObservableSet.of([
    //ShelterType.auto,
    ShelterType.module,
    //ShelterType.vault,
  ]);

  @observable
  Point? _lastTopLeft;

  @observable
  Point? _lastBottomRight;

  @computed
  List<MapObject<dynamic>> get placemarks => _cluster != null ? [_cluster!] : [];

  @computed
  List<Shelter> get shelters => _shelters;

  @computed
  ExecuteStatus get loadStatus => _loadStatus;

  @computed
  ExecuteStatus get visibleLoadStatus => _visibleLoadStatus;

  @computed
  Set<ShelterType> get activeShelterTypes => _activeShelterTypes;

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

  final _maxObjects = 2000;

  final _maxObjectsBeforeDisplayInfinity = 1500;

  final _clusterizationZoomLevel = 13;

  final _largeMapObjectId = const MapObjectId('large_clusterized_placemark_collection');

  final _moduleIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.modularShelterIcon.path,
  );

  final _autoIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.entranceShelterIcon.path,
  );

  final _vaultIcon = BitmapDescriptor.fromAssetImage(
    AppAssets.png.basementShelterIcon.path,
  );

  @action
  Future<void> reloadActiveShelters() async {
    if (_shelters.isNotEmpty) {
      _shelterPlacemarks
        ..clear()
        ..addAll(_shelters.where((s) => _activeShelterTypes.contains(s.type)).map(_shelterToMapObject));

      _visibleShelterPlacemarks.removeWhere(
        (s) => !_shelterPlacemarks.contains(s),
      );

      final lastTopLeft = _lastTopLeft;
      final lastBottomRight = _lastBottomRight;
      if (lastTopLeft != null && lastBottomRight != null) {
        await loadVisibleShelters(
          topLeft: lastTopLeft,
          bottomRight: lastBottomRight,
        );
      }

      return;
    }
  }

  @action
  Future<void> loadShelters() async {
    _loadStatus = ExecuteStatus.loading;

    final hasConnection = await connectionService.isConnected();
    if (hasConnection) {
      await _loadOnlineShelters();
    } else {
      await _loadOfflineShelters();
    }
  }

  Future<void> _loadOnlineShelters() async {
    final alreadySaved = await sheltersStorage.exists;
    final lastUpdatedDate = settingsStorage.getUpdateDate();
    if (alreadySaved && lastUpdatedDate != null) {
      final result = await sheltersRepository.getUpdatedShelters(lastUpdatedDate);

      switch (result) {
        case SuccessResult(:final value):
          if (value.isNotEmpty) {
            await sheltersStorage.saveAndUpdateShelters(value);
          }

          await settingsStorage.setUpdateDate(date: DateTime.now());

          await _loadOfflineShelters();

          return;
        case FailedResult():
          _loadStatus = ExecuteStatus.failed;
          return;
      }
    } else {
      final result = await sheltersRepository.getShelters();

      switch (result) {
        case SuccessResult(:final value):
          await settingsStorage.setUpdateDate(date: DateTime.now());

          await sheltersStorage.saveShelters(value);

          _shelters.addAll(value);

          _shelterPlacemarks.addAll(value.where((s) => _activeShelterTypes.contains(s.type)).map(_shelterToMapObject));

          _loadStatus = ExecuteStatus.success;
          return;
        case FailedResult():
          _loadStatus = ExecuteStatus.failed;
          return;
      }
    }
  }

  Future<void> _loadOfflineShelters() async {
    final alreadySaved = await sheltersStorage.exists;

    if (!alreadySaved) {
      _loadStatus = ExecuteStatus.failed;
      return;
    } else {
      final savedShelters = await sheltersStorage.getSavedShelters();

      _shelters.addAll(savedShelters);

      _shelterPlacemarks.addAll(savedShelters.where((s) => _activeShelterTypes.contains(s.type)).map(_shelterToMapObject));

      _loadStatus = ExecuteStatus.success;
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

    _lastTopLeft = topLeft;
    _lastBottomRight = bottomRight;

    _visibleLoadStatus = ExecuteStatus.loading;

    _visibleShelterPlacemarks
      ..removeWhere(
        (s) => !_isPointInRegion(
          point: Point(latitude: s.point.latitude, longitude: s.point.longitude),
          topLeft: topLeft,
          bottomRight: bottomRight,
        ),
      )
      ..addAll(
        _shelterPlacemarks.where(
          (s) => _isPointInRegion(
            point: Point(latitude: s.point.latitude, longitude: s.point.longitude),
            topLeft: topLeft,
            bottomRight: bottomRight,
          ),
        ),
      );

    _cluster = ClusterizedPlacemarkCollection(
      mapId: _largeMapObjectId,
      minZoom: _clusterizationZoomLevel,
      radius: 40,
      placemarks: _visibleShelterPlacemarks.take(_maxObjects).toList(),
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

    await Future.delayed(const Duration(milliseconds: 300));

    _visibleLoadStatus = ExecuteStatus.success;
  }

  @action
  Future<void> toggleFilterShelterType({
    required ShelterType shelterType,
    required bool isOn,
  }) async {
    if (isOn) {
      _activeShelterTypes.add(shelterType);
    } else {
      _activeShelterTypes.remove(shelterType);
    }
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
        text: cluster.size > _maxObjectsBeforeDisplayInfinity ? '∞' : cluster.size.toString(),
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
    );
  }
}
