import 'package:container/view/a_picker_challenge.dart';
import 'package:container/view/alert_dialog_page.dart';
import 'package:container/view/buttons.dart';
import 'package:container/view/circular_progress_indicator.dart';
import 'package:container/view/data_table_page.dart';
import 'package:container/view/grid_view_page.dart';
import 'package:container/view/harry_stack_page.dart';
import 'package:container/view/linear_progress_indicator.dart';
import 'package:container/view/list_view.dart';
import 'package:container/view/scroll_view.dart';
import 'package:container/view/search_bar_page.dart';
import 'package:container/view/segmented_controls.dart';
import 'package:container/view/sliders_page.dart';
import 'package:container/view/stepper_page.dart';
import 'package:container/view/switches_page.dart';
import 'package:container/view/tabbar_page.dart';
import 'package:container/view/textfield_page.dart';
import 'package:flutter/material.dart';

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
      home: ListViewPage(),
    );
  }
}
