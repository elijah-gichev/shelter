// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shelters_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SheltersState on _SheltersStateBase, Store {
  Computed<List<MapObject<dynamic>>>? _$mapObjectsComputed;

  @override
  List<MapObject<dynamic>> get mapObjects => (_$mapObjectsComputed ??=
          Computed<List<MapObject<dynamic>>>(() => super.mapObjects,
              name: '_SheltersStateBase.mapObjects'))
      .value;
  Computed<ExecuteStatus>? _$loadStatusComputed;

  @override
  ExecuteStatus get loadStatus =>
      (_$loadStatusComputed ??= Computed<ExecuteStatus>(() => super.loadStatus,
              name: '_SheltersStateBase.loadStatus'))
          .value;

  late final _$_mapObjectsAtom =
      Atom(name: '_SheltersStateBase._mapObjects', context: context);

  @override
  ObservableList<MapObject<dynamic>> get _mapObjects {
    _$_mapObjectsAtom.reportRead();
    return super._mapObjects;
  }

  @override
  set _mapObjects(ObservableList<MapObject<dynamic>> value) {
    _$_mapObjectsAtom.reportWrite(value, super._mapObjects, () {
      super._mapObjects = value;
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

  late final _$loadSheltersAsyncAction =
      AsyncAction('_SheltersStateBase.loadShelters', context: context);

  @override
  Future<void> loadShelters() {
    return _$loadSheltersAsyncAction.run(() => super.loadShelters());
  }

  @override
  String toString() {
    return '''
mapObjects: ${mapObjects},
loadStatus: ${loadStatus}
    ''';
  }
}
