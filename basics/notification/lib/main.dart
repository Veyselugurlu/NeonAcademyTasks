import 'package:flutter/material.dart';
import 'package:notfication/service/notification_service.dart';
import 'package:notfication/view/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secret Decryption Mission',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[200],
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
