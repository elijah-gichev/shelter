import 'package:alert_api/alert_api.dart' as alert_api;
import 'package:auth_api/auth_api.dart' as auth_api;
import 'package:belgorod_shelter/src/core/client/dio_client.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:messages_api/messages_api.dart' as messages_api;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shelters_api/shelters_api.dart' as shelters_api;
import 'package:yandex_geocoder/yandex_geocoder.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences => SharedPreferences.getInstance();

  @lazySingleton
  Connectivity get connectivity => Connectivity();

  @lazySingleton
  DioClient get dioClient => _dioClient;

  @lazySingleton
  YandexGeocoder get geocoder => YandexGeocoder(apiKey: '920c39bb-35a0-403e-b80c-2e23248dd015');

  // Data
  auth_api.AuthControllerApi get authApi => auth_api.AuthControllerApi(_dioClient.dio, auth_api.standardSerializers);
  shelters_api.PoiControllerApi get sheltersApi => shelters_api.PoiControllerApi(_dioClient.dio, shelters_api.standardSerializers);
  messages_api.MessageControllerApi get messagesApi => messages_api.MessageControllerApi(_dioClient.dio, messages_api.standardSerializers);
  alert_api.EventControllerApi get alertApi => alert_api.EventControllerApi(_dioClient.dio, alert_api.standardSerializers);

  final _dioClient = DioClient();
}
