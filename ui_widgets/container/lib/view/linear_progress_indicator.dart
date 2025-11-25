import 'package:flutter/material.dart';

class AladdinProgressPage extends StatefulWidget {
  const AladdinProgressPage({super.key});

  @override
  State<AladdinProgressPage> createState() => _AladdinProgressPageState();
}

class _AladdinProgressPageState extends State<AladdinProgressPage> {
  int _progress = 0;
  int _cycleCount = 0;

  void _incrementProgress() {
    setState(() {
      _progress++;

      if (_progress > 10) {
        _progress = 0;
        _cycleCount++;
        if (_cycleCount >= 2) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Gorevi basari ile tamamladin"),
              content: Text("2 tur tamamladın"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Tamam"),
                ),
              ],
            ),
          );
          _cycleCount = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double progressValue = _progress / 10;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Aladdin Progress Challenge"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "İlerleme $_progress / 10",
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: progressValue,
              minHeight: 20,
              backgroundColor: Colors.black,
              color: Colors.blue,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _incrementProgress,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                padding: const EdgeInsets.all(10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("İlerle"),
            ),
          ],
        ),
      ),
    );
  }
}
