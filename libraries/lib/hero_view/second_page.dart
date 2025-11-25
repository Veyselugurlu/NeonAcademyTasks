// Sayfa 2
import 'package:flutter/material.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  final List<String> correctPath = [
    "up",
    "right",
    "right",
    "down",
    "left",
    "up",
    "left",
  ];
  final List<String> playerMoves = [];
  String message = "";

  void move(String direction) {
    setState(() {
      playerMoves.add(direction);

      if (playerMoves.length > correctPath.length ||
          playerMoves[playerMoves.length - 1] !=
              correctPath[playerMoves.length - 1]) {
        message = "You're trapped, try again!";
        playerMoves.clear();
      } else if (playerMoves.length == correctPath.length) {
        message = "Congratulations, you did it!";
      } else {
        message = "Keep going...";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("The Maze")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Hero(
            tag: "mazeImage",
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                'assets/images/panda.jpg',
                width: 300,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            message,
            style: TextStyle(
              fontSize: 18,
              color: message.contains("Congratulations")
                  ? Colors.green
                  : Colors.red,
            ),
          ),
          const SizedBox(height: 30),
          Column(
            children: [
              IconButton(
                onPressed: () => move("up"),
                icon: const Icon(
                  Icons.arrow_upward,
                  size: 40,
                  color: Colors.blue,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      size: 40,
                      color: Colors.blue,
                    ),
                    onPressed: () => move("left"),
                  ),
                  const SizedBox(width: 40),
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_forward,
                      size: 40,
                      color: Colors.blue,
                    ),
                    onPressed: () => move("right"),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(
                  Icons.arrow_downward,
                  size: 40,
                  color: Colors.blue,
                ),
                onPressed: () => move("down"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
