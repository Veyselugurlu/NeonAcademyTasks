import 'package:flutter/material.dart';
import 'package:libraries/hero_view/second_page.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Welcomde to Maze Start Page"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              "Welcome to the maze. If you succeed, you are ready for the real world",
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20),
          Hero(
            tag: "Maze Imagine",
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                'assets/images/cat.jpg',
                height: 200,
                width: 200,
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  transitionDuration: Duration(milliseconds: 750),
                  pageBuilder: (_, _, _) => const SecondPage(),
                  transitionsBuilder: (_, animation, _, child) {
                    return SlideTransition(
                      position:
                          Tween<Offset>(
                            begin: Offset(0, 1),
                            end: Offset(0, 0),
                          ).animate(
                            CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeInOut,
                            ),
                          ),
                      child: child,
                    );
                  },
                ),
              );
            },
            child: Text("Next"),
          ),
        ],
      ),
    );
  }
}
