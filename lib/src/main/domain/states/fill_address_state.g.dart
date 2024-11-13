// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fill_address_state.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$FillAddressState on _FillAddressStateBase, Store {
  Computed<Point>? _$initialPositionComputed;

  @override
  Point get initialPosition => (_$initialPositionComputed ??= Computed<Point>(
          () => super.initialPosition,
          name: '_FillAddressStateBase.initialPosition'))
      .value;
  Computed<ExecuteStatus>? _$fillStatusComputed;

  @override
  ExecuteStatus get fillStatus =>
      (_$fillStatusComputed ??= Computed<ExecuteStatus>(() => super.fillStatus,
              name: '_FillAddressStateBase.fillStatus'))
          .value;
  Computed<List<SuggestItem>>? _$fromAddressSuggestsComputed;

  @override
  List<SuggestItem> get fromAddressSuggests =>
      (_$fromAddressSuggestsComputed ??= Computed<List<SuggestItem>>(
              () => super.fromAddressSuggests,
              name: '_FillAddressStateBase.fromAddressSuggests'))
          .value;
  Computed<List<SuggestItem>>? _$toAddressSuggestsComputed;

  @override
  List<SuggestItem> get toAddressSuggests => (_$toAddressSuggestsComputed ??=
          Computed<List<SuggestItem>>(() => super.toAddressSuggests,
              name: '_FillAddressStateBase.toAddressSuggests'))
      .value;
  Computed<Point?>? _$fromAddressPointComputed;

  @override
  Point? get fromAddressPoint => (_$fromAddressPointComputed ??=
          Computed<Point?>(() => super.fromAddressPoint,
              name: '_FillAddressStateBase.fromAddressPoint'))
      .value;
  Computed<Point?>? _$toAddressPointComputed;

  @override
  Point? get toAddressPoint =>
      (_$toAddressPointComputed ??= Computed<Point?>(() => super.toAddressPoint,
              name: '_FillAddressStateBase.toAddressPoint'))
          .value;
  Computed<String?>? _$fromAddressStringComputed;

  @override
  String? get fromAddressString => (_$fromAddressStringComputed ??=
          Computed<String?>(() => super.fromAddressString,
              name: '_FillAddressStateBase.fromAddressString'))
      .value;
  Computed<String?>? _$toAddressStringComputed;

  @override
  String? get toAddressString => (_$toAddressStringComputed ??=
          Computed<String?>(() => super.toAddressString,
              name: '_FillAddressStateBase.toAddressString'))
      .value;
  Computed<bool>? _$readyToBuildRouteComputed;

  @override
  bool get readyToBuildRoute => (_$readyToBuildRouteComputed ??= Computed<bool>(
          () => super.readyToBuildRoute,
          name: '_FillAddressStateBase.readyToBuildRoute'))
      .value;

  late final _$_fillStatusAtom =
      Atom(name: '_FillAddressStateBase._fillStatus', context: context);

  @override
  ExecuteStatus get _fillStatus {
    _$_fillStatusAtom.reportRead();
    return super._fillStatus;
  }

  @override
  set _fillStatus(ExecuteStatus value) {
    _$_fillStatusAtom.reportWrite(value, super._fillStatus, () {
      super._fillStatus = value;
    });
  }

  late final _$_suggestStatusAtom =
      Atom(name: '_FillAddressStateBase._suggestStatus', context: context);

  @override
  ExecuteStatus get _suggestStatus {
    _$_suggestStatusAtom.reportRead();
    return super._suggestStatus;
  }

  @override
  set _suggestStatus(ExecuteStatus value) {
    _$_suggestStatusAtom.reportWrite(value, super._suggestStatus, () {
      super._suggestStatus = value;
    });
  }

  late final _$_fromAddressStringAtom =
      Atom(name: '_FillAddressStateBase._fromAddressString', context: context);

  @override
  String? get _fromAddressString {
    _$_fromAddressStringAtom.reportRead();
    return super._fromAddressString;
  }

  @override
  set _fromAddressString(String? value) {
    _$_fromAddressStringAtom.reportWrite(value, super._fromAddressString, () {
      super._fromAddressString = value;
    });
  }

  late final _$_defaultFromAddressStringAtom = Atom(
      name: '_FillAddressStateBase._defaultFromAddressString',
      context: context);

  @override
  String? get _defaultFromAddressString {
    _$_defaultFromAddressStringAtom.reportRead();
    return super._defaultFromAddressString;
  }

  @override
  set _defaultFromAddressString(String? value) {
    _$_defaultFromAddressStringAtom
        .reportWrite(value, super._defaultFromAddressString, () {
      super._defaultFromAddressString = value;
    });
  }

  late final _$_fromAddressSuggestsAtom = Atom(
      name: '_FillAddressStateBase._fromAddressSuggests', context: context);

  @override
  ObservableList<SuggestItem> get _fromAddressSuggests {
    _$_fromAddressSuggestsAtom.reportRead();
    return super._fromAddressSuggests;
  }

  @override
  set _fromAddressSuggests(ObservableList<SuggestItem> value) {
    _$_fromAddressSuggestsAtom.reportWrite(value, super._fromAddressSuggests,
        () {
      super._fromAddressSuggests = value;
    });
  }

  late final _$_toAddressStringAtom =
      Atom(name: '_FillAddressStateBase._toAddressString', context: context);

  @override
  String? get _toAddressString {
    _$_toAddressStringAtom.reportRead();
    return super._toAddressString;
  }

  @override
  set _toAddressString(String? value) {
    _$_toAddressStringAtom.reportWrite(value, super._toAddressString, () {
      super._toAddressString = value;
    });
  }

  late final _$_toAddressSuggestsAtom =
      Atom(name: '_FillAddressStateBase._toAddressSuggests', context: context);

  @override
  ObservableList<SuggestItem> get _toAddressSuggests {
    _$_toAddressSuggestsAtom.reportRead();
    return super._toAddressSuggests;
  }

  @override
  set _toAddressSuggests(ObservableList<SuggestItem> value) {
    _$_toAddressSuggestsAtom.reportWrite(value, super._toAddressSuggests, () {
      super._toAddressSuggests = value;
    });
  }

  late final _$_fromAddressPointAtom =
      Atom(name: '_FillAddressStateBase._fromAddressPoint', context: context);

  @override
  Point? get _fromAddressPoint {
    _$_fromAddressPointAtom.reportRead();
    return super._fromAddressPoint;
  }

  @override
  set _fromAddressPoint(Point? value) {
    _$_fromAddressPointAtom.reportWrite(value, super._fromAddressPoint, () {
      super._fromAddressPoint = value;
    });
  }

  late final _$_toAddressPointAtom =
      Atom(name: '_FillAddressStateBase._toAddressPoint', context: context);

  @override
  Point? get _toAddressPoint {
    _$_toAddressPointAtom.reportRead();
    return super._toAddressPoint;
  }

  @override
  set _toAddressPoint(Point? value) {
    _$_toAddressPointAtom.reportWrite(value, super._toAddressPoint, () {
      super._toAddressPoint = value;
    });
  }

  late final _$initAsyncAction =
      AsyncAction('_FillAddressStateBase.init', context: context);

  @override
  Future<void> init() {
    return _$initAsyncAction.run(() => super.init());
  }

  late final _$loadFromAddressAsyncAction =
      AsyncAction('_FillAddressStateBase.loadFromAddress', context: context);

  @override
  Future<void> loadFromAddress(Point fromAddressPoint) {
    return _$loadFromAddressAsyncAction
        .run(() => super.loadFromAddress(fromAddressPoint));
  }

  late final _$suggestFromAddressAsyncAction =
      AsyncAction('_FillAddressStateBase.suggestFromAddress', context: context);

  @override
  Future<void> suggestFromAddress(String query) {
    return _$suggestFromAddressAsyncAction
        .run(() => super.suggestFromAddress(query));
  }

  late final _$setFromAddressAsyncAction =
      AsyncAction('_FillAddressStateBase.setFromAddress', context: context);

  @override
  Future<void> setFromAddress(SuggestItem item) {
    return _$setFromAddressAsyncAction.run(() => super.setFromAddress(item));
  }

  late final _$clearFromAddressAsyncAction =
      AsyncAction('_FillAddressStateBase.clearFromAddress', context: context);

  @override
  Future<void> clearFromAddress() {
    return _$clearFromAddressAsyncAction.run(() => super.clearFromAddress());
  }

  late final _$suggestToAddressAsyncAction =
      AsyncAction('_FillAddressStateBase.suggestToAddress', context: context);

  @override
  Future<void> suggestToAddress(String query) {
    return _$suggestToAddressAsyncAction
        .run(() => super.suggestToAddress(query));
  }

  late final _$setToAddressAsyncAction =
      AsyncAction('_FillAddressStateBase.setToAddress', context: context);

  @override
  Future<void> setToAddress(SuggestItem item) {
    return _$setToAddressAsyncAction.run(() => super.setToAddress(item));
  }

  late final _$clearToAddressAsyncAction =
      AsyncAction('_FillAddressStateBase.clearToAddress', context: context);

  @override
  Future<void> clearToAddress() {
    return _$clearToAddressAsyncAction.run(() => super.clearToAddress());
  }

  late final _$clearAsyncAction =
      AsyncAction('_FillAddressStateBase.clear', context: context);

  @override
  Future<void> clear() {
    return _$clearAsyncAction.run(() => super.clear());
  }

  @override
  String toString() {
    return '''
initialPosition: ${initialPosition},
fillStatus: ${fillStatus},
fromAddressSuggests: ${fromAddressSuggests},
toAddressSuggests: ${toAddressSuggests},
fromAddressPoint: ${fromAddressPoint},
toAddressPoint: ${toAddressPoint},
fromAddressString: ${fromAddressString},
toAddressString: ${toAddressString},
readyToBuildRoute: ${readyToBuildRoute}
    ''';
  }
}
