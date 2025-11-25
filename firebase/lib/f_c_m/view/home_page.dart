import 'package:firebase/f_c_m/service/local_notification.dart';
import 'package:flutter/material.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  String _fcmToken = 'Token yükleniyor...';
  final FCMService _fcmService = FCMService();

  @override
  void initState() {
    super.initState();
    _fcmService.initializeFCM();
    _loadFCMToken();
  }

  void _loadFCMToken() async {
    final token = await _fcmService.getFCMToken();
    setState(() {
      _fcmToken = token ?? 'Token alınamadı.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Etheria Beacon Sistemi'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'FCM Beacon Görevi Başarılı!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Etheria vatandaşları artık gerçek zamanlı uyarıları alacak. ',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 40),
              const Text(
                'Cihaz FCM Tokenı:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              SelectableText(
                _fcmToken,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  color: Colors.green,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Bu tokenı Firebase Console\'da test bildirimi göndermek için kullanabilirsiniz.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
