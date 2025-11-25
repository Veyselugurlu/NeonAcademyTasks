import 'package:flutter/material.dart';

class ScrollViewPage extends StatelessWidget {
  const ScrollViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double labelHeight = screenHeight * 0.23;

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Scroll View")),
      body: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification.metrics.pixels ==
              scrollNotification.metrics.maxScrollExtent) {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                title: Text("Uyarı !!!"),
                content: Text(
                  "Scroll Viewin Sonuna Ulaştınız Dünyayı Kurtardın Tony!",
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("tamam"),
                  ),
                ],
              ),
            );
          }
          return true;
        },
        child: SingleChildScrollView(
          child: Column(
            children: [
              for (int i = 1; i <= 8; i++)
                Container(
                  margin: EdgeInsets.all(10),
                  height: labelHeight - 30,
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    "Label : $i",
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
