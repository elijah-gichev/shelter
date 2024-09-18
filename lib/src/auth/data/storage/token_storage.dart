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

    return jwtTokenValue;
  }

  Future<void> updateJWT({
    required String jwtToken,
  }) =>
      prefs.setString(
        _jwtTokenKey,
        jwtToken,
      );

  Future<void> clear() => prefs.remove(
        _jwtTokenKey,
      );
}
