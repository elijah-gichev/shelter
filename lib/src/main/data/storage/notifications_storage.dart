import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class NotificationsStorage {
  const NotificationsStorage({
    required this.prefs,
  });
  static const _offlineModeKey = 'offline_mode';

  final SharedPreferences prefs;

  bool getIsOfflineMode() {
    final isOfflineMode = prefs.getBool(_offlineModeKey);

    return isOfflineMode ?? false;
  }

  Future<void> setIsOfflineMode({
    required bool isOfflineMode,
  }) async {
    await prefs.setBool(
      _offlineModeKey,
      isOfflineMode,
    );
  }

  Future<void> clear() => prefs.remove(
        _offlineModeKey,
      );
}
