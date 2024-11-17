import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class SettingsStorage {
  const SettingsStorage({
    required this.prefs,
  });
  static const _updateDateKey = 'update_date';

  static const _phoneKey = 'phone';

  static final _updateDateFormat = DateFormat('yyyy-MM-dd');

  final SharedPreferences prefs;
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

  String? getPhone() {
    final phone = prefs.getString(_phoneKey);

    return phone;
  }

  Future<void> setPhone({
    required String phone,
  }) async {
    await prefs.setString(
      _phoneKey,
      phone,
    );
  }

  Future<void> clear() async {
    await prefs.remove(_updateDateKey);
    await prefs.remove(_phoneKey);
  }
}
