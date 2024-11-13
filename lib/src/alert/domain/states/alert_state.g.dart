// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AlertState on _AlertStateBase, Store {
  Computed<DangerStatus>? _$dangerStatusComputed;

  @override
  DangerStatus get dangerStatus => (_$dangerStatusComputed ??=
          Computed<DangerStatus>(() => super.dangerStatus,
              name: '_AlertStateBase.dangerStatus'))
      .value;
  Computed<List<Danger>>? _$dangersComputed;

  @override
  List<Danger> get dangers =>
      (_$dangersComputed ??= Computed<List<Danger>>(() => super.dangers,
              name: '_AlertStateBase.dangers'))
          .value;
  Computed<ExecuteStatus>? _$loadStatusComputed;

  @override
  ExecuteStatus get loadStatus =>
      (_$loadStatusComputed ??= Computed<ExecuteStatus>(() => super.loadStatus,
              name: '_AlertStateBase.loadStatus'))
          .value;

  late final _$_dangerStatusAtom =
      Atom(name: '_AlertStateBase._dangerStatus', context: context);

  @override
  DangerStatus? get _dangerStatus {
    _$_dangerStatusAtom.reportRead();
    return super._dangerStatus;
  }

  @override
  set _dangerStatus(DangerStatus? value) {
    _$_dangerStatusAtom.reportWrite(value, super._dangerStatus, () {
      super._dangerStatus = value;
    });
  }

  late final _$_dangersAtom =
      Atom(name: '_AlertStateBase._dangers', context: context);

  @override
  ObservableList<Danger> get _dangers {
    _$_dangersAtom.reportRead();
    return super._dangers;
  }

  @override
  set _dangers(ObservableList<Danger> value) {
    _$_dangersAtom.reportWrite(value, super._dangers, () {
      super._dangers = value;
    });
  }

  late final _$_loadStatusAtom =
      Atom(name: '_AlertStateBase._loadStatus', context: context);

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

  late final _$updateAlertStatusAsyncAction =
      AsyncAction('_AlertStateBase.updateAlertStatus', context: context);

  @override

  Future<void> updateAlertStatus() {
    return _$updateAlertStatusAsyncAction.run(() => super.updateAlertStatus());
  }

  @override
  String toString() {
    return '''
dangerStatus: ${dangerStatus},
dangers: ${dangers},
loadStatus: ${loadStatus}
    ''';
  }
}
