// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shelters_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SheltersState on _SheltersStateBase, Store {
  Computed<List<MapObject<dynamic>>>? _$placemarksComputed;

  @override
  List<MapObject<dynamic>> get placemarks => (_$placemarksComputed ??=
          Computed<List<MapObject<dynamic>>>(() => super.placemarks,
              name: '_SheltersStateBase.placemarks'))
      .value;
  Computed<PointWithAddress?>? _$fromRoutePointComputed;

  @override
  PointWithAddress? get fromRoutePoint => (_$fromRoutePointComputed ??=
          Computed<PointWithAddress?>(() => super.fromRoutePoint,
              name: '_SheltersStateBase.fromRoutePoint'))
      .value;
  Computed<PointWithAddress?>? _$toRoutePointComputed;

  @override
  PointWithAddress? get toRoutePoint => (_$toRoutePointComputed ??=
          Computed<PointWithAddress?>(() => super.toRoutePoint,
              name: '_SheltersStateBase.toRoutePoint'))
      .value;
  Computed<bool>? _$hasRouteComputed;

  @override
  bool get hasRoute =>
      (_$hasRouteComputed ??= Computed<bool>(() => super.hasRoute,
              name: '_SheltersStateBase.hasRoute'))
          .value;
  Computed<List<Shelter>>? _$sheltersComputed;

  @override
  List<Shelter> get shelters =>
      (_$sheltersComputed ??= Computed<List<Shelter>>(() => super.shelters,
              name: '_SheltersStateBase.shelters'))
          .value;
  Computed<ExecuteStatus>? _$loadStatusComputed;

  @override
  ExecuteStatus get loadStatus =>
      (_$loadStatusComputed ??= Computed<ExecuteStatus>(() => super.loadStatus,
              name: '_SheltersStateBase.loadStatus'))
          .value;
  Computed<ExecuteStatus>? _$visibleLoadStatusComputed;

  @override
  ExecuteStatus get visibleLoadStatus => (_$visibleLoadStatusComputed ??=
          Computed<ExecuteStatus>(() => super.visibleLoadStatus,
              name: '_SheltersStateBase.visibleLoadStatus'))
      .value;
  Computed<Set<ShelterType>>? _$activeShelterTypesComputed;

  @override
  Set<ShelterType> get activeShelterTypes => (_$activeShelterTypesComputed ??=
          Computed<Set<ShelterType>>(() => super.activeShelterTypes,
              name: '_SheltersStateBase.activeShelterTypes'))
      .value;
  Computed<int>? _$countPlacemarksNearRouteComputed;

  @override
  int get countPlacemarksNearRoute => (_$countPlacemarksNearRouteComputed ??=
          Computed<int>(() => super.countPlacemarksNearRoute,
              name: '_SheltersStateBase.countPlacemarksNearRoute'))
      .value;
  Computed<Point>? _$initialPositionComputed;

  @override
  Point get initialPosition => (_$initialPositionComputed ??= Computed<Point>(
          () => super.initialPosition,
          name: '_SheltersStateBase.initialPosition'))
      .value;
  Computed<Point>? _$currentPositionComputed;

  @override
  Point get currentPosition => (_$currentPositionComputed ??= Computed<Point>(
          () => super.currentPosition,
          name: '_SheltersStateBase.currentPosition'))
      .value;

  late final _$_sheltersAtom =
      Atom(name: '_SheltersStateBase._shelters', context: context);

  @override
  ObservableList<Shelter> get _shelters {
    _$_sheltersAtom.reportRead();
    return super._shelters;
  }

  @override
  set _shelters(ObservableList<Shelter> value) {
    _$_sheltersAtom.reportWrite(value, super._shelters, () {
      super._shelters = value;
    });
  }

  late final _$_shelterPlacemarksAtom =
      Atom(name: '_SheltersStateBase._shelterPlacemarks', context: context);

  @override
  ObservableList<PlacemarkMapObject> get _shelterPlacemarks {
    _$_shelterPlacemarksAtom.reportRead();
    return super._shelterPlacemarks;
  }

  @override
  set _shelterPlacemarks(ObservableList<PlacemarkMapObject> value) {
    _$_shelterPlacemarksAtom.reportWrite(value, super._shelterPlacemarks, () {
      super._shelterPlacemarks = value;
    });
  }

  late final _$_visibleShelterPlacemarksAtom = Atom(
      name: '_SheltersStateBase._visibleShelterPlacemarks', context: context);

  @override
  ObservableSet<PlacemarkMapObject> get _visibleShelterPlacemarks {
    _$_visibleShelterPlacemarksAtom.reportRead();
    return super._visibleShelterPlacemarks;
  }

  @override
  set _visibleShelterPlacemarks(ObservableSet<PlacemarkMapObject> value) {
    _$_visibleShelterPlacemarksAtom
        .reportWrite(value, super._visibleShelterPlacemarks, () {
      super._visibleShelterPlacemarks = value;
    });
  }

  late final _$_clusterAtom =
      Atom(name: '_SheltersStateBase._cluster', context: context);

  @override
  ClusterizedPlacemarkCollection? get _cluster {
    _$_clusterAtom.reportRead();
    return super._cluster;
  }

  @override
  set _cluster(ClusterizedPlacemarkCollection? value) {
    _$_clusterAtom.reportWrite(value, super._cluster, () {
      super._cluster = value;
    });
  }

  late final _$_routeAtom =
      Atom(name: '_SheltersStateBase._route', context: context);

  @override
  ObservableList<PolylineMapObject> get _route {
    _$_routeAtom.reportRead();
    return super._route;
  }

  @override
  set _route(ObservableList<PolylineMapObject> value) {
    _$_routeAtom.reportWrite(value, super._route, () {
      super._route = value;
    });
  }

  late final _$_placemarksNearRouteAtom =
      Atom(name: '_SheltersStateBase._placemarksNearRoute', context: context);

  @override
  ObservableList<PlacemarkMapObject> get _placemarksNearRoute {
    _$_placemarksNearRouteAtom.reportRead();
    return super._placemarksNearRoute;
  }

  @override
  set _placemarksNearRoute(ObservableList<PlacemarkMapObject> value) {
    _$_placemarksNearRouteAtom.reportWrite(value, super._placemarksNearRoute,
        () {
      super._placemarksNearRoute = value;
    });
  }

  late final _$_mePlacemarkAtom =
      Atom(name: '_SheltersStateBase._mePlacemark', context: context);

  @override
  PlacemarkMapObject? get _mePlacemark {
    _$_mePlacemarkAtom.reportRead();
    return super._mePlacemark;
  }

  @override
  set _mePlacemark(PlacemarkMapObject? value) {
    _$_mePlacemarkAtom.reportWrite(value, super._mePlacemark, () {
      super._mePlacemark = value;
    });
  }

  late final _$_targetPlacemarkAtom =
      Atom(name: '_SheltersStateBase._targetPlacemark', context: context);

  @override
  PlacemarkMapObject? get _targetPlacemark {
    _$_targetPlacemarkAtom.reportRead();
    return super._targetPlacemark;
  }

  @override
  set _targetPlacemark(PlacemarkMapObject? value) {
    _$_targetPlacemarkAtom.reportWrite(value, super._targetPlacemark, () {
      super._targetPlacemark = value;
    });
  }

  late final _$_loadStatusAtom =
      Atom(name: '_SheltersStateBase._loadStatus', context: context);

  @override
  ExecuteStatus get _loadStatus {
    _$_loadStatusAtom.reportRead();
    return super._loadStatus;
  }

  @override
  set _loadStatus(ExecuteStatus value) {
    _$_loadStatusAtom.reportWrite(value, super._loadStatus, () {
      super._loadStatus = value;
    });
  }

  late final _$_visibleLoadStatusAtom =
      Atom(name: '_SheltersStateBase._visibleLoadStatus', context: context);

  @override
  ExecuteStatus get _visibleLoadStatus {
    _$_visibleLoadStatusAtom.reportRead();
    return super._visibleLoadStatus;
  }

  @override
  set _visibleLoadStatus(ExecuteStatus value) {
    _$_visibleLoadStatusAtom.reportWrite(value, super._visibleLoadStatus, () {
      super._visibleLoadStatus = value;
    });
  }

  late final _$_activeShelterTypesAtom =
      Atom(name: '_SheltersStateBase._activeShelterTypes', context: context);

  @override
  ObservableSet<ShelterType> get _activeShelterTypes {
    _$_activeShelterTypesAtom.reportRead();
    return super._activeShelterTypes;
  }

  @override
  set _activeShelterTypes(ObservableSet<ShelterType> value) {
    _$_activeShelterTypesAtom.reportWrite(value, super._activeShelterTypes, () {
      super._activeShelterTypes = value;
    });
  }

  late final _$_lastTopLeftAtom =
      Atom(name: '_SheltersStateBase._lastTopLeft', context: context);

  @override
  Point? get _lastTopLeft {
    _$_lastTopLeftAtom.reportRead();
    return super._lastTopLeft;
  }

  @override
  set _lastTopLeft(Point? value) {
    _$_lastTopLeftAtom.reportWrite(value, super._lastTopLeft, () {
      super._lastTopLeft = value;
    });
  }

  late final _$_lastBottomRightAtom =
      Atom(name: '_SheltersStateBase._lastBottomRight', context: context);

  @override
  Point? get _lastBottomRight {
    _$_lastBottomRightAtom.reportRead();
    return super._lastBottomRight;
  }

  @override
  set _lastBottomRight(Point? value) {
    _$_lastBottomRightAtom.reportWrite(value, super._lastBottomRight, () {
      super._lastBottomRight = value;
    });
  }

  late final _$_currentZoomAtom =
      Atom(name: '_SheltersStateBase._currentZoom', context: context);

  @override
  double? get _currentZoom {
    _$_currentZoomAtom.reportRead();
    return super._currentZoom;
  }

  @override
  set _currentZoom(double? value) {
    _$_currentZoomAtom.reportWrite(value, super._currentZoom, () {
      super._currentZoom = value;
    });
  }

  late final _$_fromRoutePointAtom =
      Atom(name: '_SheltersStateBase._fromRoutePoint', context: context);

  @override
  PointWithAddress? get _fromRoutePoint {
    _$_fromRoutePointAtom.reportRead();
    return super._fromRoutePoint;
  }

  @override
  set _fromRoutePoint(PointWithAddress? value) {
    _$_fromRoutePointAtom.reportWrite(value, super._fromRoutePoint, () {
      super._fromRoutePoint = value;
    });
  }

  late final _$_toRoutePointAtom =
      Atom(name: '_SheltersStateBase._toRoutePoint', context: context);

  @override
  PointWithAddress? get _toRoutePoint {
    _$_toRoutePointAtom.reportRead();
    return super._toRoutePoint;
  }

  @override
  set _toRoutePoint(PointWithAddress? value) {
    _$_toRoutePointAtom.reportWrite(value, super._toRoutePoint, () {
      super._toRoutePoint = value;
    });
  }

  late final _$_currentPositionAtom =
      Atom(name: '_SheltersStateBase._currentPosition', context: context);

  @override
  Point get _currentPosition {
    _$_currentPositionAtom.reportRead();
    return super._currentPosition;
  }

  @override
  set _currentPosition(Point value) {
    _$_currentPositionAtom.reportWrite(value, super._currentPosition, () {
      super._currentPosition = value;
    });
  }

  late final _$updateGeoLocationAsyncAction =
      AsyncAction('_SheltersStateBase.updateGeoLocation', context: context);

  @override
  Future<void> updateGeoLocation() {
    return _$updateGeoLocationAsyncAction.run(() => super.updateGeoLocation());
  }

  late final _$setCurrentPositionAsyncAction =
      AsyncAction('_SheltersStateBase.setCurrentPosition', context: context);

  @override
  Future<void> setCurrentPosition(Point currentPosition) {
    return _$setCurrentPositionAsyncAction
        .run(() => super.setCurrentPosition(currentPosition));
  }

  late final _$reloadActiveSheltersAsyncAction =
      AsyncAction('_SheltersStateBase.reloadActiveShelters', context: context);

  @override
  Future<void> reloadActiveShelters() {
    return _$reloadActiveSheltersAsyncAction
        .run(() => super.reloadActiveShelters());
  }

  late final _$loadSheltersAsyncAction =
      AsyncAction('_SheltersStateBase.loadShelters', context: context);

  @override
  Future<void> loadShelters() {
    return _$loadSheltersAsyncAction.run(() => super.loadShelters());
  }

  late final _$loadVisibleSheltersAsyncAction =
      AsyncAction('_SheltersStateBase.loadVisibleShelters', context: context);

  @override
  Future<void> loadVisibleShelters(
      {required Point topLeft,
      required Point bottomRight,
      required double? currentZoom}) {
    return _$loadVisibleSheltersAsyncAction.run(() => super.loadVisibleShelters(
        topLeft: topLeft, bottomRight: bottomRight, currentZoom: currentZoom));
  }

  late final _$toggleFilterShelterTypeAsyncAction = AsyncAction(
      '_SheltersStateBase.toggleFilterShelterType',
      context: context);

  @override
  Future<void> toggleFilterShelterType(
      {required ShelterType shelterType, required bool isOn}) {
    return _$toggleFilterShelterTypeAsyncAction.run(() =>
        super.toggleFilterShelterType(shelterType: shelterType, isOn: isOn));
  }

  late final _$buildRouteAsyncAction =
      AsyncAction('_SheltersStateBase.buildRoute', context: context);

  @override
  Future<void> buildRoute(
      {required Point fromPoint,
      required Point toPoint,
      required BuildRouteType routeType,
      String? fromAddress,
      String? toAddress}) {
    return _$buildRouteAsyncAction.run(() => super.buildRoute(
        fromPoint: fromPoint,
        toPoint: toPoint,
        routeType: routeType,
        fromAddress: fromAddress,
        toAddress: toAddress));
  }

  late final _$clearRouteAsyncAction =
      AsyncAction('_SheltersStateBase.clearRoute', context: context);

  @override
  Future<void> clearRoute() {
    return _$clearRouteAsyncAction.run(() => super.clearRoute());
  }

  @override
  String toString() {
    return '''
placemarks: ${placemarks},
fromRoutePoint: ${fromRoutePoint},
toRoutePoint: ${toRoutePoint},
hasRoute: ${hasRoute},
shelters: ${shelters},
loadStatus: ${loadStatus},
visibleLoadStatus: ${visibleLoadStatus},
activeShelterTypes: ${activeShelterTypes},
countPlacemarksNearRoute: ${countPlacemarksNearRoute},
initialPosition: ${initialPosition},
currentPosition: ${currentPosition}
    ''';
  }
}
