import 'package:flutter/material.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';

class MyHomeRemote extends StatefulWidget {
  const MyHomeRemote({super.key});

  @override
  State<MyHomeRemote> createState() => _MyHomeRemoteState();
}

class _MyHomeRemoteState extends State<MyHomeRemote> {
  String _contestName = 'Yükleniyor...';
  String _contestYear = '....';
  bool _isHidden = true;
  bool _isLoading = true;

  final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;

  @override
  void initState() {
    super.initState();
    _initializeRemoteConfig();
  }

  Future<void> _initializeRemoteConfig() async {
    await _remoteConfig.setDefaults(<String, dynamic>{
      'contest_name': 'Eurovision Song Contest',
      'contest_year': 2022,
      'is_logo_hidden': false,
    });

    try {
      // fetchTimeout ve minimumFetchInterval ayarlarını test için düşük tutuyoruz.
      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(
            seconds: 10,
          ), // Ağa bağlanmak için bekleme süresi
          minimumFetchInterval: const Duration(minutes: 5),
        ),
      );

      await _remoteConfig.fetch();

      // Çekilen değerleri etkinleştirir, böylece get... metotları güncel değerleri döndürür.
      await _remoteConfig.activate();

      _contestName = _remoteConfig.getString('contest_name');
      _contestYear = _remoteConfig.getInt('contest_year').toString();
      _isHidden = _remoteConfig.getBool('is_logo_hidden');
    } catch (e) {
      print("Remote Config çekilirken hata oluştu: $e");
      _contestName = _remoteConfig.getString('contest_name');
      _contestYear = _remoteConfig.getInt('contest_year').toString();
      _isHidden = _remoteConfig.getBool('is_logo_hidden');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Remote Config Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _isLoading ? null : _initializeRemoteConfig,
          ),
        ],
      ),
      body: Center(
        child:
            _isLoading
                ? const CircularProgressIndicator()
                : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _contestName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _contestYear,
                      style: const TextStyle(fontSize: 20, color: Colors.grey),
                    ),
                    const SizedBox(height: 30),

                    Visibility(
                      visible: !_isHidden,
                      child: Image.asset('assets/images/1.png', height: 150),
                    ),

                    if (_isHidden)
                      const Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Text(
                          "Organizasyon logosu şu an gizlenmiştir.",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
      ),
    );
  }
}
