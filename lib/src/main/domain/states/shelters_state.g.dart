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
  Computed<Point>? _$cameraPointComputed;

  @override
  Point get cameraPoint =>
      (_$cameraPointComputed ??= Computed<Point>(() => super.cameraPoint,
              name: '_SheltersStateBase.cameraPoint'))
          .value;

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
      {required Point topLeft, required Point bottomRight}) {
    return _$loadVisibleSheltersAsyncAction.run(() =>
        super.loadVisibleShelters(topLeft: topLeft, bottomRight: bottomRight));
  }

  @override
  String toString() {
    return '''
placemarks: ${placemarks},
loadStatus: ${loadStatus},
visibleLoadStatus: ${visibleLoadStatus},
cameraPoint: ${cameraPoint}
    ''';
  }
}
