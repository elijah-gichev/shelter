import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';

@singleton
class ConnectionService {
  ConnectionService(this.connectivity) {
    _connectionSubscription = connectivity.onConnectivityChanged.listen((result) {
      final hasConnection = _connectivityResultToHasConnection(result);
      _hasConnectionController.add(hasConnection);
    });
  }

  final Connectivity connectivity;

  late final StreamSubscription<List<ConnectivityResult>> _connectionSubscription;

  final _hasConnectionController = StreamController<bool>.broadcast();

  Stream<bool> get hasConnectionStream => _hasConnectionController.stream;

  Future<bool> isConnected() async {
    final connectivityResult = await connectivity.checkConnectivity();
    return _connectivityResultToHasConnection(connectivityResult);
  }

  void close() {
    _connectionSubscription.cancel();
  }

  bool _connectivityResultToHasConnection(List<ConnectivityResult> result) {
    return result.contains(ConnectivityResult.mobile) || result.contains(ConnectivityResult.wifi);
  }
}
