import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@singleton
class LaunchStorage {
  const LaunchStorage(this.sharedPreferences);

  final SharedPreferences sharedPreferences;

  static const _key = 'isFirstLaunch';

  bool isFirstLaunch() {
    return sharedPreferences.getBool(_key) ?? true;
  }

  Future<bool> setFirstLaunch() async {
    return sharedPreferences.setBool(_key, false);
  }
}
