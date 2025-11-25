import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const String DECRYPT_CHANNEL_ID = 'decrypt_mission_channel';
  static const String PROGRESS_CHANNEL_ID = 'progress_channel';

  static Future<void> init() async {
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }

    const AndroidInitializationSettings androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initSettings = InitializationSettings(
      android: androidInit,
    );

    await _plugin.initialize(initSettings);

    await _createNotificationChannels();
  }

  static Future<void> _createNotificationChannels() async {

    final platform =
        _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();

    if (platform != null) {
      // Mesaj çözme sonucu bildirimi kanalı Yüksek Öncelik
      const AndroidNotificationChannel decryptChannel =
          AndroidNotificationChannel(
            DECRYPT_CHANNEL_ID,
            'Secret Decryption Results',
            description: 'Gizli şifre çözme sonuçlarının bildirimi.',
            importance: Importance.max,
          );

      // İlerleme çubuğu bildirimi kanalı (Düşük Öncelikli)
      const AndroidNotificationChannel progressChannel =
          AndroidNotificationChannel(
            PROGRESS_CHANNEL_ID,
            'Decryption Progress',
            description: 'Şifre çözme süreci ilerlemesi.',
            importance: Importance.low,
          );

      await platform.createNotificationChannel(decryptChannel);
      await platform.createNotificationChannel(progressChannel);
    }
  }

  static Future<void> showDecryptedNotification({
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          DECRYPT_CHANNEL_ID,
          'Secret Decryption Results',
          channelDescription: 'Gizli şifre çözme sonuçları.',
          importance: Importance.max,
          priority: Priority.max,
          playSound: true,
          styleInformation: BigTextStyleInformation(''),
        );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    // Başarılı/Başarısız sonuç bildirimi
    await _plugin.show(0, title, body, details);
  }

  static Future<void> showProgressNotification(int progress, int max) async {
    final AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          PROGRESS_CHANNEL_ID,
          'Decryption Progress',
          channelDescription: 'Şifre çözme ilerlemesi.',
          importance: Importance.low,
          priority: Priority.low,
          showProgress: true,
          maxProgress: max,
          progress: progress,
          onlyAlertOnce: true,
          playSound: false,
          enableVibration: false,
          subText: '$progress / $max seconds',
        );

    final NotificationDetails details = NotificationDetails(
      android: androidDetails,
    );

    // İlerleme bildirimi (ID: 999)
    await _plugin.show(
      999,
      'Processing...',
      'Time elapsed: $progress seconds',
      details,
    );
  }

  static Future<void> cancelProgressNotification() async {
    // İlerleme çubuğu bildirimini sonlandırır
    await _plugin.cancel(999);
  }
}
