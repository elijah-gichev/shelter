import 'package:belgorod_shelter/src/core/models/execute_status.dart';
import 'package:belgorod_shelter/src/core/models/result.dart';
import 'package:belgorod_shelter/src/core/utils/utils.dart';
import 'package:belgorod_shelter/src/main/domain/repositories/geo_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

part 'fill_address_state.g.dart';

@singleton
// ignore: library_private_types_in_public_api
class FillAddressState = _FillAddressStateBase with _$FillAddressState;

abstract class _FillAddressStateBase with Store {
  _FillAddressStateBase({
    required this.geoRepository,
  });

  final GeoRepository geoRepository;

  @observable
  ExecuteStatus _fillStatus = ExecuteStatus.undefined;

  @observable
  ExecuteStatus _suggestStatus = ExecuteStatus.undefined;

  @observable
  String? _fromAddressString;

  @observable
  String? _defaultFromAddressString;

  @observable
  // ignore: prefer_final_fields
  ObservableList<SuggestItem> _fromAddressSuggests = ObservableList();

  @observable
  String? _toAddressString;

  @observable
  // ignore: prefer_final_fields
  ObservableList<SuggestItem> _toAddressSuggests = ObservableList();

  @observable
  Point? _fromAddressPoint;

  @observable
  Point? _toAddressPoint;

  @computed
  Point get initialFromPoint {
    final userPoint = geoRepository.currentPoint;

    if (userPoint != null) {
      final isBeyondBelgorod = Utils.isBeyondBelgorodRadius(point: userPoint);
      return isBeyondBelgorod ? Utils.belgorodCenter : userPoint;
    } else {
      return Utils.belgorodCenter;
    }
  }

  @computed
  ExecuteStatus get fillStatus => _fillStatus;

  @computed
  List<SuggestItem> get fromAddressSuggests => _fromAddressSuggests;

  @computed
  List<SuggestItem> get toAddressSuggests => _toAddressSuggests;

  @computed
  Point? get fromAddressPoint => _fromAddressPoint;

  @computed
  Point? get toAddressPoint => _toAddressPoint;

  @computed
  String? get fromAddressString => _fromAddressString;

  @computed
  String? get toAddressString => _toAddressString;

  @computed
  bool get readyToBuildRoute => _fromAddressPoint != null && _toAddressPoint != null;

  @action
  Future<void> init() async {
    _fillStatus = ExecuteStatus.loading;

    _fromAddressPoint = initialFromPoint;
    await _loadFromAddress();

    _fillStatus = ExecuteStatus.success;
  }

  Future<void> _loadFromAddress() async {
    _fillStatus = ExecuteStatus.loading;

    final fromAddressPoint = _fromAddressPoint;
    if (fromAddressPoint == null) {
      return;
    }

    final result = await geoRepository.getOSMAddressFromPoint(fromAddressPoint);
    switch (result) {
      case SuccessResult<String>(:final value):
        _defaultFromAddressString = _fromAddressString = value;
        _fillStatus = ExecuteStatus.success;
      case FailedResult<String>():
        _defaultFromAddressString = _fromAddressString = _pointString();

        _fillStatus = ExecuteStatus.failed;
    }
  }

  @action
  Future<void> suggestFromAddress(String query) async {
    if (_suggestStatus.isLoading) {
      return;
    }

    _suggestStatus = ExecuteStatus.loading;

    final result = await geoRepository.suggestAddresses(
      query: query,
      userPosition: initialFromPoint,
    );
    switch (result) {
      case SuccessResult(:final value):
        _fromAddressSuggests
          ..clear()
          ..addAll(value);
        _suggestStatus = ExecuteStatus.success;
      case FailedResult():
        _suggestStatus = ExecuteStatus.failed;
    }
  }

  @action
  Future<void> setFromAddress(SuggestItem item) async {
    _fromAddressPoint = item.center;
    _fromAddressString = item.displayText;
  }

  @action
  Future<void> clearFromAddress() async {
    _fromAddressPoint = null;
    _fromAddressString = _defaultFromAddressString;
  }

  @action
  Future<void> suggestToAddress(String query) async {
    _suggestStatus = ExecuteStatus.loading;

    final result = await geoRepository.suggestAddresses(
      query: query,
      userPosition: initialFromPoint,
    );
    switch (result) {
      case SuccessResult(:final value):
        _toAddressSuggests
          ..clear()
          ..addAll(value);
        _suggestStatus = ExecuteStatus.success;
      case FailedResult():
        _suggestStatus = ExecuteStatus.failed;
    }
  }

  @action
  Future<void> setToAddress(SuggestItem item) async {
    _toAddressPoint = item.center;
    _toAddressString = item.displayText;
  }

  @action
  Future<void> clearToAddress() async {
    _toAddressPoint = null;
    _toAddressString = null;
  }

  @action
  Future<void> clear() async {
    await clearFromAddress();
    await clearToAddress();
    _fromAddressSuggests.clear();
    _toAddressSuggests.clear();
    _fillStatus = ExecuteStatus.undefined;
    _suggestStatus = ExecuteStatus.undefined;
  }

  String? _pointString() {
    final fromAddressPoint = _fromAddressPoint;
    if (fromAddressPoint == null) {
      return null;
    }

    return '(${fromAddressPoint.latitude}, ${fromAddressPoint.longitude})';
  }
}
