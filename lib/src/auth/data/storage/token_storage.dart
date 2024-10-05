import 'package:belgorod_shelter/src/core/client/log.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class TokenStorage {
  const TokenStorage({
    required this.prefs,
  });
  static const _jwtTokenKey = 'jwt_token';

  final SharedPreferences prefs;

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
  }

  Future<void> clear() => prefs.remove(
        _jwtTokenKey,
      );
}
