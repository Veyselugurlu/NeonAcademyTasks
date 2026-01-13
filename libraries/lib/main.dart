import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/material.dart';
import 'package:libraries/ad_view/home_page.dart';
import 'package:libraries/adapty_view/in_app_screen.dart';
import 'package:libraries/hero_view/first_page.dart';
import 'package:libraries/lottie_rive/view/splash_screen.dart';
import 'package:libraries/lottie_rive/viewmodel/shareping_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ChangeNotifierProvider(
      create: (_) => SharpeningViewModel(),
      child: const SharpeningMissionApp(),
    ),
  );
}

class SharpeningMissionApp extends StatelessWidget {
  const SharpeningMissionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Decryption Mission',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
