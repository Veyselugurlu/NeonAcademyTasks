import 'dart:async';

import 'package:flutter/material.dart';

class IndicatorChallengePage extends StatefulWidget {
  const IndicatorChallengePage({super.key});

  @override
  State<IndicatorChallengePage> createState() => _IndicatorChallengePageState();
}

class _IndicatorChallengePageState extends State<IndicatorChallengePage> {
  int _counter = 0;
  bool _showIndicator = false;
  Color _indicatorColor = Colors.green;

  Timer? _timer;

  void _startCounting() {
    setState(() {
      _counter = 0;
      _showIndicator = true;
      _indicatorColor = Colors.green;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _counter++;

        if (_counter % 10 == 0) {
          _indicatorColor =
              Colors.primaries[(_counter ~/ 10) % Colors.primaries.length];
        }
        if (_counter >= 100) {
          _showIndicator = false;
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Counter & Indicator")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (_showIndicator)
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: _indicatorColor,
                  shape: BoxShape.circle,
                ),
              ),
            SizedBox(height: 20),
            Text(
              '$_counter',
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(onPressed: _startCounting, child: Text("Başlat")),
          ],
        ),
      ),
    );
  }
}
