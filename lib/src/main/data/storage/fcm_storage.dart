import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class FcmStorage {
  const FcmStorage({
    required this.prefs,
  });
  static const _fcmTokenKey = 'fcmTokenKey';

  final SharedPreferences prefs;

  Future<String?> getToken() async {
    return prefs.getString(_fcmTokenKey);
  }

  Future<void> setToken(String token) async {
    await prefs.setString(_fcmTokenKey, token);
  }

  Future<void> clear() async {
    await prefs.remove(_fcmTokenKey);
  }
}
