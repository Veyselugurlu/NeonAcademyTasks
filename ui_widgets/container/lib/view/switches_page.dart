import 'package:flutter/material.dart';

class SwitchesPage extends StatefulWidget {
  const SwitchesPage({super.key});

  @override
  State<SwitchesPage> createState() => _SwitchesPageState();
}

class _SwitchesPageState extends State<SwitchesPage> {
  bool isOn = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Switches")),
      body: Container(
        color: isOn ? Colors.greenAccent : const Color.fromARGB(255, 84, 15, 9),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Açık Yeşil / Kapalı Kırmızı",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
              Switch(
                value: isOn,
                onChanged: (value) {
                  setState(() {
                    isOn = value;
                  });
                },
                activeThumbColor: Colors.black,
                inactiveTrackColor: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
