import 'dart:async';

import 'package:belgorod_shelter/src/core/client/log.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class TokenStorage {
  TokenStorage({
    required this.prefs,
  });
  static const _jwtTokenKey = 'jwt_token';

  final SharedPreferences prefs;

  final _tokenStatusController = StreamController<bool>();

  Stream<bool> get tokenStatus => _tokenStatusController.stream;

  bool get isTokenStored => getJWT() != null;

  String? getJWT() {
    final jwtTokenValue = prefs.getString(_jwtTokenKey);
    log('jwtToken: $jwtTokenValue');

    return jwtTokenValue;
  }

  Future<void> updateJWT({
    required String jwtToken,
  }) async {
    log('jwtToken: $jwtToken');
    await prefs.setString(
      _jwtTokenKey,
      jwtToken,
    );
    _tokenStatusController.add(true);
  }

  Future<void> clear() async {
    await prefs.remove(
      _jwtTokenKey,
    );

    _tokenStatusController.add(false);
  }

  void close() {
    _tokenStatusController.close();
  }
}
