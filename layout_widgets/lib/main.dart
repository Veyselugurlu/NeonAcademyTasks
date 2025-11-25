import 'package:flutter/material.dart';
import 'package:layout_widgets/view/comedy_club_page.dart';
import 'package:layout_widgets/view/fin_smart_flexibility.dart';
import 'package:layout_widgets/view/future_tech_challenge.dart';
import 'package:layout_widgets/view/travel_ease_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ComedyClubPage(),
    );
  }
}
