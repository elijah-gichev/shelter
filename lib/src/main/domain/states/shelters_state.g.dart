// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shelters_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SheltersState on _SheltersStateBase, Store {
  Computed<List<Shelter>>? _$sheltersComputed;

  @override
  List<Shelter> get shelters =>
      (_$sheltersComputed ??= Computed<List<Shelter>>(() => super.shelters,
              name: '_SheltersStateBase.shelters'))
          .value;
  Computed<List<MapObject<dynamic>>>? _$visibleMapObjectsComputed;

  @override
  List<MapObject<dynamic>> get visibleMapObjects =>
      (_$visibleMapObjectsComputed ??= Computed<List<MapObject<dynamic>>>(
              () => super.visibleMapObjects,
              name: '_SheltersStateBase.visibleMapObjects'))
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

  late final _$_visibleMapObjectsAtom =
      Atom(name: '_SheltersStateBase._visibleMapObjects', context: context);

  @override
  ObservableList<MapObject<dynamic>> get _visibleMapObjects {
    _$_visibleMapObjectsAtom.reportRead();
    return super._visibleMapObjects;
  }

  @override
  set _visibleMapObjects(ObservableList<MapObject<dynamic>> value) {
    _$_visibleMapObjectsAtom.reportWrite(value, super._visibleMapObjects, () {
      super._visibleMapObjects = value;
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
shelters: ${shelters},
visibleMapObjects: ${visibleMapObjects},
loadStatus: ${loadStatus},
visibleLoadStatus: ${visibleLoadStatus},
cameraPoint: ${cameraPoint}
    ''';
  }
}
