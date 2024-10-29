import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

import 'package:belgorod_shelter/src/core/constants/app_colors.dart';
import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/data/services/connection_service.dart';
import 'package:belgorod_shelter/src/main/data/storage/settings_storage.dart';
import 'package:belgorod_shelter/src/main/data/storage/shelters_storage.dart';
import 'package:belgorod_shelter/src/main/domain/models/point_with_address.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter.dart';
import 'package:belgorod_shelter/src/main/domain/models/shelter_type.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/geo_repository.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/shelters_repository.dart';
// ignore: depend_on_referenced_packages
import 'package:collection/collection.dart';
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

  ShelterPlacemarkBuilder? shelterPlacemarkBuilder;

  MePlacemarkBuilder? mePlacemarkBuilder;

  TargetPlacemarkBuilder? targetPlacemarkBuilder;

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
  // ignore: prefer_final_fields
  ObservableList<PolylineMapObject> _route = ObservableList();

  @observable
  // ignore: prefer_final_fields
  ObservableList<PlacemarkMapObject> _placemarksNearRoute = ObservableList();

  @observable
  // ignore: prefer_final_fields
  ObservableList<PlacemarkMapObject> _areaPlacemarksNearRoute = ObservableList();

  @observable
  // ignore: prefer_final_fields
  PlacemarkMapObject? _mePlacemark;

  @observable
  // ignore: prefer_final_fields
  PlacemarkMapObject? _targetPlacemark;

  @observable
  ExecuteStatus _loadStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _visibleLoadStatus = ExecuteStatus.undefined;

  @observable
  // ignore: prefer_final_fields
  ObservableSet<ShelterType> _activeShelterTypes = ObservableSet.of([
    ShelterType.module,
  ]);

  @observable
  Point? _lastTopLeft;

  @observable
  Point? _lastBottomRight;

  @observable
  double? _currentZoom;

  @observable
  PointWithAddress? _fromRoutePoint;

  @observable
  PointWithAddress? _toRoutePoint;

  @computed
  List<MapObject<dynamic>> get placemarks {
    if (_cluster != null && _currentZoom != null && _currentZoom! >= _clusterizationZoomLevel) {
      return [..._visibleShelterPlacemarks.take(_maxObjects), ..._route];
    }

    if (_cluster != null) {
      return [_cluster!, ..._route];
    }

    return [];
  }

  @computed
  PointWithAddress? get fromRoutePoint => _fromRoutePoint;

  @computed
  PointWithAddress? get toRoutePoint => _toRoutePoint;

  @computed
  bool get hasRoute => _route.isNotEmpty;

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

  void init({
    required ShelterPlacemarkBuilder shelterPlacemarkBuilder,
    required MePlacemarkBuilder mePlacemarkBuilder,
    required TargetPlacemarkBuilder targetPlacemarkBuilder,
  }) {
    this.shelterPlacemarkBuilder = shelterPlacemarkBuilder;
    this.mePlacemarkBuilder = mePlacemarkBuilder;
    this.targetPlacemarkBuilder = targetPlacemarkBuilder;
  }

  @action
  Future<void> reloadActiveShelters() async {
    if (_shelters.isNotEmpty) {
      _shelterPlacemarks
        ..clear()
        ..addAll(_shelters.where((s) => _activeShelterTypes.contains(s.type)).map(shelterPlacemarkBuilder!));

      _visibleShelterPlacemarks.removeWhere(
        (s) => !_shelterPlacemarks.contains(s),
      );

      final lastTopLeft = _lastTopLeft;
      final lastBottomRight = _lastBottomRight;
      if (lastTopLeft != null && lastBottomRight != null) {
        await loadVisibleShelters(
          topLeft: lastTopLeft,
          bottomRight: lastBottomRight,
          currentZoom: _currentZoom,
        );

        await _drawPlacemarksNearRoute();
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

          _shelterPlacemarks.addAll(value.where((s) => _activeShelterTypes.contains(s.type)).map(shelterPlacemarkBuilder!));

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

      _shelterPlacemarks.addAll(savedShelters.where((s) => _activeShelterTypes.contains(s.type)).map(shelterPlacemarkBuilder!));

      _loadStatus = ExecuteStatus.success;
      return;
    }
  }

  @action
  Future<void> loadVisibleShelters({
    required Point topLeft,
    required Point bottomRight,
    required double? currentZoom,
  }) async {
    if (_visibleLoadStatus.isLoading) {
      return;
    }

    _lastTopLeft = topLeft;
    _lastBottomRight = bottomRight;
    _currentZoom = currentZoom;

    _visibleLoadStatus = ExecuteStatus.loading;

    _mePlacemark = mePlacemarkBuilder!.call(cameraPoint);

    bool isPlacemarksNearRoute(PlacemarkMapObject s) => _placemarksNearRoute.firstWhereOrNull((s2) => s2.mapId == s.mapId) != null;

    bool isPointInRegion(Point p) => _isPointInRegion(
          point: p,
          topLeft: topLeft,
          bottomRight: bottomRight,
        );

    _visibleShelterPlacemarks
      ..removeWhere(
        (s) => !isPointInRegion(s.point) && !isPlacemarksNearRoute(s),
      )
      ..addAll(
        _shelterPlacemarks.where(
          (s) => isPointInRegion(s.point) && !isPlacemarksNearRoute(s),
        ),
      )
      ..add(_mePlacemark!);

    _buildCluster();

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

  @action
  Future<void> buildSearchRoute({
    required String fromAddress,
    required String toAddress,
  }) async {
    if (_visibleLoadStatus.isLoading) {
      return;
    }

    _visibleLoadStatus = ExecuteStatus.loading;

    final fromPointResult = await geoRepository.getYandexPointFromAddress(fromAddress);
    final toPointResult = await geoRepository.getYandexPointFromAddress(toAddress);

    Point? fromPoint;
    Point? toPoint;

    switch (fromPointResult) {
      case SuccessResult<Point>(:final value):
        fromPoint = value;
        break;
      case FailedResult<Point>():
        _visibleLoadStatus = ExecuteStatus.failed;
        return;
    }

    switch (toPointResult) {
      case SuccessResult<Point>(:final value):
        toPoint = value;
        break;
      case FailedResult<Point>():
        _visibleLoadStatus = ExecuteStatus.failed;
        return;
    }

    await buildRoute(
      fromPoint: fromPoint,
      toPoint: toPoint,
      fromAddress: fromAddress,
      toAddress: toAddress,
    );
  }

  @action
  Future<void> buildRoute({
    required Point fromPoint,
    required Point toPoint,
    String? fromAddress,
    String? toAddress,
  }) async {
    if (_visibleLoadStatus.isLoading) {
      return;
    }

    _visibleLoadStatus = ExecuteStatus.loading;

    _route.clear();
    _placemarksNearRoute.clear();

    final resultWithSession = await YandexDriving.requestRoutes(
      points: [
        RequestPoint(point: fromPoint, requestPointType: RequestPointType.wayPoint),
        RequestPoint(point: toPoint, requestPointType: RequestPointType.wayPoint),
      ],
      drivingOptions: const DrivingOptions(
        initialAzimuth: 0,
        routesCount: 1,
        avoidTolls: true,
      ),
    );

    final drivingSessionResult = await resultWithSession.$2;

    drivingSessionResult.routes?.asMap().forEach(
      (i, route) {
        _route.add(
          PolylineMapObject(
            mapId: MapObjectId('route_${i}_polyline'),
            polyline: route.geometry,
            strokeWidth: 4,
            strokeColor: AppColors.lightBlueColor,
            dashLength: 7,
            gapLength: 7,
          ),
        );
      },
    );

    await _drawPlacemarksNearRoute();

    if (fromAddress != null) {
      _fromRoutePoint = PointWithAddress(point: fromPoint, address: fromAddress);
    } else {
      final addressResult = await geoRepository.getYandexAddressFromPoint(fromPoint);

      switch (addressResult) {
        case SuccessResult<String>(:final value):
          _fromRoutePoint = PointWithAddress(point: fromPoint, address: value);
          break;
        case FailedResult<String>():
          _fromRoutePoint = PointWithAddress(point: fromPoint, address: null);
          break;
      }
    }

    if (toAddress != null) {
      _toRoutePoint = PointWithAddress(point: toPoint, address: toAddress);
    } else {
      final addressResult = await geoRepository.getYandexAddressFromPoint(toPoint);

      switch (addressResult) {
        case SuccessResult<String>(:final value):
          _toRoutePoint = PointWithAddress(point: toPoint, address: value);
          break;
        case FailedResult<String>():
          _toRoutePoint = PointWithAddress(point: toPoint, address: null);
          break;
      }
    }

    _visibleLoadStatus = ExecuteStatus.success;
  }

  @action
  Future<void> clearRoute() async {
    _route.clear();
    _placemarksNearRoute.clear();
    _visibleShelterPlacemarks.remove(_targetPlacemark!);

    _visibleShelterPlacemarks.removeAll(_areaPlacemarksNearRoute);
    _areaPlacemarksNearRoute.clear();

    final lastTopLeft = _lastTopLeft;
    final lastBottomRight = _lastBottomRight;
    if (lastTopLeft != null && lastBottomRight != null) {
      await loadVisibleShelters(
        topLeft: lastTopLeft,
        bottomRight: lastBottomRight,
        currentZoom: _currentZoom,
      );
    }
  }

  Future<void> _drawPlacemarksNearRoute() async {
    final routePoints = _route.firstOrNull?.polyline.points;

    if (routePoints == null) {
      return;
    }

    _placemarksNearRoute.clear();

    await _fillPlacemarksNearRouteV2(routePoints);

    final imageByteData = await _buildNearRoutePlacemark();

    _targetPlacemark = targetPlacemarkBuilder!.call(routePoints.last);

    _visibleShelterPlacemarks
      ..removeAll(_placemarksNearRoute)
      ..addAll(
        _placemarksNearRoute.map(
          (p) => p.copyWith(
            icon: PlacemarkIcon.single(
              PlacemarkIconStyle(
                image: BitmapDescriptor.fromBytes(imageByteData),
              ),
            ),
          ),
        ),
      )
      ..addAll(_areaPlacemarksNearRoute)
      ..add(_targetPlacemark!);

    _buildCluster();
  }

  Future<void> _fillPlacemarksNearRouteV2(List<Point> routePoints) async {
    final delta = _calcDeltaDistance(routePoints);

    final imageByteData = await _buildDotPlacemark();

    final uniquePlacemarks = <PlacemarkMapObject>{};

    PlacemarkMapObject buildAreaPlacemark(Point point) {
      return PlacemarkMapObject(
        mapId: MapObjectId('${point.latitude} ${point.longitude}'),
        point: point,
        icon: PlacemarkIcon.single(
          PlacemarkIconStyle(
            image: BitmapDescriptor.fromBytes(imageByteData),
          ),
        ),
        opacity: 1,
      );
    }

    for (final point in routePoints) {
      final topLeft = Point(latitude: point.latitude - delta, longitude: point.longitude + delta);
      final bottomRight = Point(latitude: point.latitude + delta, longitude: point.longitude - delta);

      _areaPlacemarksNearRoute.addAll([
        buildAreaPlacemark(topLeft),
        buildAreaPlacemark(bottomRight),
      ]);

      for (final p in _shelterPlacemarks) {
        if (_isPointInRegion(
          point: p.point,
          topLeft: topLeft,
          bottomRight: bottomRight,
        )) {
          uniquePlacemarks.add(p);
        }
      }
    }

    _placemarksNearRoute.addAll(uniquePlacemarks);
  }

  double _calcDeltaDistance(List<Point> routePoints) {
    const defaultDelta = 0.001;

    double maxLatDelta = 0;
    double maxLngDelta = 0;
    for (int i = 0; i < routePoints.length - 1; i++) {
      final currentPoint = routePoints[i];
      final nextPoint = routePoints[i + 1];
      maxLatDelta = math.max(maxLatDelta, (nextPoint.latitude - currentPoint.latitude).abs());
      maxLngDelta = math.max(maxLngDelta, (nextPoint.longitude - currentPoint.longitude).abs());
    }

    return math.max(math.max(maxLatDelta, maxLngDelta), defaultDelta);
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

  Future<Uint8List> _buildDotPlacemark() async {
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);
    const h = 25.0;
    const w = 25.0;
    const size = Size(h, w);
    final fillPaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    canvas.drawRect(Rect.fromCenter(center: const Offset(0, 0), width: h, height: w), fillPaint);

    final image = await recorder.endRecording().toImage(size.width.toInt(), size.height.toInt());
    final pngBytes = await image.toByteData(format: ImageByteFormat.png);

    return pngBytes!.buffer.asUint8List();
  }

  Future<Uint8List> _buildNearRoutePlacemark() async {
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);
    const size = Size(100, 100);
    final fillPaint = Paint()
      ..color = AppColors.nearRouteRedColor
      ..style = PaintingStyle.fill;

    const radius = 20.0;

    final circleOffset = Offset(size.height / 2, size.width / 2);

    canvas.drawCircle(circleOffset, radius, fillPaint);

    final image = await recorder.endRecording().toImage(size.width.toInt(), size.height.toInt());
    final pngBytes = await image.toByteData(format: ImageByteFormat.png);

    return pngBytes!.buffer.asUint8List();
  }

  void _buildCluster() {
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
}

typedef ShelterPlacemarkBuilder = PlacemarkMapObject Function(Shelter shelter);

typedef MePlacemarkBuilder = PlacemarkMapObject Function(Point point);

typedef TargetPlacemarkBuilder = PlacemarkMapObject Function(Point point);
