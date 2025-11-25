import 'package:animated_screen/cubit/aniamtion_cubit.dart';
import 'package:animated_screen/view/viking_animation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => AnimationCubit(),
      child: const MaterialApp(
        title: 'Viking Cubit Animations',
        home: VikingAnimationsScreen(),
      ),
    ),
  );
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
      home: VikingAnimationsScreen(),
    );
  }
}
