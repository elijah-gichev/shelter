import 'dart:async';
import 'dart:io';

import 'package:belgorod_shelter/src/core/client/log.dart';
import 'package:belgorod_shelter/src/core/di/container.dart';
import 'package:belgorod_shelter/src/main/data/storage/fcm_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';

@singleton
class NotificationService {
  final _hasForegraundNotificationController = StreamController<bool>();

  StreamSubscription<RemoteMessage>? _onHasForegraundNotificationSub;

  Stream<bool> get hasForegroundNotificationStream => _hasForegraundNotificationController.stream;

  Future<void> init() async {
    if (Platform.isIOS) {
      // await _setupIosNotifications();
    } else {
      await _setupAndroidNotifications();
    }
  }

  Future<void> close() async {
    await _onHasForegraundNotificationSub?.cancel();
  }

  // Future<void> _setupIosNotifications() async {
  //   // some ios hack to get fcm token because apnsToken retriving may take a long time
  //   String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();

  //   while (apnsToken == null) {
  //     await Future<void>.delayed(const Duration(milliseconds: 100));
  //     apnsToken = await FirebaseMessaging.instance.getAPNSToken();
  //   }

  //   await _getFcmToken();
  // }

  Future<void> _setupAndroidNotifications() async {
    await _getFcmToken();
  }

  Future<void> _getFcmToken() async {
    final settings = await FirebaseMessaging.instance.requestPermission();

    // if (Platform.isIOS) {
    //   await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(alert: true);
    // } else {
    //   const AndroidNotificationChannel channel = AndroidNotificationChannel(
    //     'high_importance_channel', // id
    //     'High Importance Notifications', // title
    //     description: 'This channel is used for important notifications.', // description
    //     importance: Importance.max,
    //   );

    //   final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    //   await flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);

    //   FirebaseMessaging.onMessage.listen(
    //     (message) {
    //       final notification = message.notification;
    //       final android = message.notification?.android;

    //       // If `onMessage` is triggered with a notification, construct our own
    //       // local notification to show to users using the created channel.
    //       if (notification != null && android != null) {
    //         flutterLocalNotificationsPlugin.show(
    //           notification.hashCode,
    //           notification.title,
    //           notification.body,
    //           NotificationDetails(
    //             android: AndroidNotificationDetails(
    //               channel.id,
    //               channel.name,
    //               channelDescription: channel.description,
    //               icon: 'ic_stat_kotoplan_icon_notification',
    //               onlyAlertOnce: true,
    //             ),
    //           ),
    //         );
    //       }
    //     },
    //   );
    // }

    _onHasForegraundNotificationSub = FirebaseMessaging.onMessage.listen(_firebaseMessagingForegraundHandler);

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    try {
      final fcmStorage = I.get<FcmStorage>();

      final fcmToken = await FirebaseMessaging.instance.getToken();
      if (fcmToken != null) {
        await fcmStorage.setToken(fcmToken);
      }
      log('token: $fcmToken');
      log('User granted permission: ${settings.authorizationStatus}');
    } catch (_) {}
  }

  Future<void> _firebaseMessagingForegraundHandler(RemoteMessage message) async {
    _hasForegraundNotificationController.add(true);

    log('Handling a foregraund message: ${message.messageId}');
  }

  Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    // If you're going to use other Firebase services in the background, such as Firestore,
    // make sure you call `initializeApp` before using other Firebase services.
    //await Firebase.initializeApp();

    log('Handling a background message: ${message.messageId}');
  }
}
