import 'dart:async';

import 'package:belgorod_shelter/src/auth/data/storage/token_storage.dart';
import 'package:belgorod_shelter/src/core/client/dio_client.dart';
import 'package:belgorod_shelter/src/core/di/container.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'src/app.dart';

void main() async {
  await runZonedGuarded(_body, _onError);
}

Future<void> _body() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  await Firebase.initializeApp();

  await _initClient();

  // FlutterError.onError = (errorDetails) {
  //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  // };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  // PlatformDispatcher.instance.onError = (error, stack) {
  //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  //   return true;
  // };

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      //systemNavigationBarColor: Colors.transparent,
      //systemNavigationBarDividerColor: Colors.transparent,
    ),
  );

  // final data = await PlatformAssetBundle().load('assets/ca/lets-encrypt-r3.pem');
  // SecurityContext.defaultContext.setTrustedCertificatesBytes(
  //   data.buffer.asUint8List(),
  // );

  return runApp(const App());
}

Future<void> _initClient() async {
  I<DioClient>().init(
    tokenStorage: I<TokenStorage>(),
  );
}

void _onError(final Object error, final StackTrace stack) {
  //
}
