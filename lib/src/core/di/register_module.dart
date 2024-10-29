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
  YandexGeocoder get geocoder => YandexGeocoder(apiKey: 'dc7b49ae-204e-446e-a0f2-89608095f72a');

  // Data
  auth_api.AuthControllerApi get authApi => auth_api.AuthControllerApi(_dioClient.dio, auth_api.standardSerializers);
  shelters_api.PoiControllerApi get sheltersApi => shelters_api.PoiControllerApi(_dioClient.dio, shelters_api.standardSerializers);
  messages_api.MessageControllerApi get messagesApi => messages_api.MessageControllerApi(_dioClient.dio, messages_api.standardSerializers);

  final _dioClient = DioClient();
}
