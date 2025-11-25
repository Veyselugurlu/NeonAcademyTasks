import 'package:flutter/material.dart';

class ButtonPage extends StatefulWidget {
  const ButtonPage({super.key});

  @override
  State<ButtonPage> createState() => _ButtonTasksPageState();
}

class _ButtonTasksPageState extends State<ButtonPage> {
  bool isExtraButtonEnabled = false; // Task 4
  bool isHighlight = false; // Task 3
  bool isShaking = false; // Task 5

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Wild West Buttons")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Task 1: Dropdown Butonu
              PopupMenuButton<String>(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  color: Colors.orange,
                  child: const Text(
                    "Sheriff Missions",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                onSelected: (value) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("elected: $value")));
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: "Call Backup",
                    child: Text("Call Backup"),
                  ),
                  const PopupMenuItem(
                    value: "Warn the Public",
                    child: Text("Warn the Public"),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // task 2:
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(color: Colors.black, width: 2),
                  ),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text("Special Offers of the Day"),
                        backgroundColor: Colors.blueGrey,
                        content: Text("Buy 2 drinks, get 1 free"),
                      );
                    },
                  );
                },
                child: Text("Special Offers of the Day"),
              ),
              const SizedBox(height: 20),

              // task 3: Vigilante Highlight Button
              Listener(
                onPointerDown: (_) => setState(() => isHighlight = true),
                onPointerUp: (_) => setState(() => isHighlight = false),
                onPointerCancel: (_) => setState(() => isHighlight = false),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isHighlight ? Colors.yellow : Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/star.png",
                        width: 24,
                        height: 24,
                        fit: BoxFit.contain,
                        color: Colors.purple,
                        colorBlendMode: BlendMode.srcIn,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "Avenger Button",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // task 4: Blacksmith Enable/Disable Button
              ElevatedButton(
                onPressed: isExtraButtonEnabled
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Additional Button Clicked"),
                          ),
                        );
                      }
                    : null,
                child: const Text("Additional Button"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => setState(() {
                  isExtraButtonEnabled = !isExtraButtonEnabled;
                }),
                child: const Text("Trigger the Blacksmith Button"),
              ),
              const SizedBox(height: 20),

              // task 5: Bank Robber Shake Buton
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("You're Shaking the Vault!")),
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  margin: EdgeInsets.symmetric(horizontal: isShaking ? 10 : 0),
                  color: Colors.brown,
                  height: 50,
                  width: 200,
                  child: const Center(
                    child: Text(
                      "Robbery Button",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
