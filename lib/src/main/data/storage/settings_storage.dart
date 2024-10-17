import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class SettingsStorage {
  const SettingsStorage({
    required this.prefs,
  });
  static const _offlineModeKey = 'offline_mode';

  static const _updateDateKey = 'update_date';

  static final _updateDateFormat = DateFormat('yyyy-MM-dd');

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

  DateTime? getUpdateDate() {
    final data = prefs.getString(_updateDateKey);

    final date = data != null ? DateTime.parse(data) : null;

    return date;
  }

  Future<void> setUpdateDate({
    required DateTime date,
  }) async {
    final data = _updateDateFormat.format(date);

    await prefs.setString(
      _updateDateKey,
      data,
    );
  }

  Future<void> clear() => prefs.remove(
        _offlineModeKey,
      );
}
