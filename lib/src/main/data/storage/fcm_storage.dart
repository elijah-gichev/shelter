import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class FcmStorage {
  const FcmStorage({
    required this.prefs,
  });
  static const _fcmTokenKey = 'fcmTokenKey';

  static const _fcmEnabledKey = 'fcmEnabledKey';

  final SharedPreferences prefs;

  Future<String?> getToken() async {
    return prefs.getString(_fcmTokenKey);
  }

  Future<bool> getPushEnabled() async {
    return prefs.getBool(_fcmEnabledKey) ?? true;
  }

  Future<void> setToken(String token) async {
    await prefs.setString(_fcmTokenKey, token);
  }

  Future<void> setPushEnabled(bool enabled) async {
    await prefs.setBool(_fcmEnabledKey, enabled);
  }

  Future<void> clear() async {
    await prefs.remove(_fcmTokenKey);

    await prefs.remove(_fcmEnabledKey);
  }
}
