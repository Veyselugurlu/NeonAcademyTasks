import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

const AndroidNotificationChannel highPriorityChannel =
    AndroidNotificationChannel(
      'high_priority_alerts',
      'Yüksek Öncelikli Fırtına Uyarıları',
      description: 'Etheria krallığındaki fırtına ve büyülü tehlike uyarıları.',
      importance: Importance.max,
    );

Future<void> handleBackgroundMessage(RemoteMessage message) async {
  await Firebase.initializeApp();
  if (kDebugMode) {
    print('-----------------------------------------');
    print('ARKA PLAN MESAJI GELDİ: ${message.messageId}');
    print('Veri: ${message.data}');
    print('Bildirim Başlığı: ${message.notification?.title}');
    print('-----------------------------------------');
  }
}

class FCMService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future<void> initializeFCM() async {
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      sound: true,
      criticalAlert: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      if (kDebugMode) {
        print('Kullanıcı bildirim iznini verdi.');
      }
    } else {
      if (kDebugMode) {
        print('Kullanıcı bildirim iznini reddetti veya vermedi.');
      }
    }

    await _setupLocalNotifications();

    _handleForegroundMessages();

    _handleNotificationInteraction();
  }

  Future<String?> getFCMToken() async {
    return await _fcm.getToken();
  }

  Future<void> _setupLocalNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(highPriorityChannel);

    await _fcm.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  void _handleForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final RemoteNotification? notification = message.notification;
      final AndroidNotification? android = notification?.android;

      print('FOREGROUND MESAJI GELDİ: ${notification?.title}');

      if (notification != null && android != null) {
        flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              highPriorityChannel.id,
              highPriorityChannel.name,
              channelDescription: highPriorityChannel.description,
              icon: android.smallIcon,
            ),
          ),
        );
      }
    });
  }

  void _handleNotificationInteraction() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (kDebugMode) {
        print('Kullanıcı bildirime tıkladı: ${message.data}');
      }
    });
  }
}
