import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SegmentedControlPage extends StatefulWidget {
  const SegmentedControlPage({super.key});

  @override
  State<SegmentedControlPage> createState() => _SegmentedControlPageState();
}

class _SegmentedControlPageState extends State<SegmentedControlPage> {
  String _selectedSegment = 'Neon Academy 2023';

  final Map<String, Widget> segments = const {
    'Neon Academy 2023': Text('Neon Academy 2023'),
    'Neon': Text('Neon'),
    'Apps': Text('Apps'),
  };

  Color _getBackgroundColor() {
    switch (_selectedSegment) {
      case 'Neon Academy 2023':
        return Colors.pinkAccent;
      case 'Neon':
        return Colors.greenAccent;
      case 'Apps':
        return Colors.blueAccent;
      default:
        return Colors.white;
    }
  }

  double _getSegmentWidth() {
    switch (_selectedSegment) {
      case 'Neon Academy 2023':
        return 340;
      case 'Neon':
        return 280;
      case 'Apps':
        return 220;
      default:
        return 280;
    }
  }

  double _getFontSize() {
    switch (_selectedSegment) {
      case 'Neon Academy 2023':
        return 16;
      case 'Neon':
        return 14;
      case 'Apps':
        return 12;
      default:
        return 14;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _getBackgroundColor(),
      appBar: AppBar(title: const Text("Segmented Control")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              width: _getSegmentWidth(),
              padding: const EdgeInsets.all(8),
              child: CupertinoSegmentedControl<String>(
                children: {
                  'Neon Academy 2023': Text(
                    'Neon Academy 2023',
                    style: TextStyle(
                      fontSize: _getFontSize(),
                      color: Colors.black,
                    ),
                  ),
                  'Neon': Text(
                    'Neon',
                    style: TextStyle(
                      fontSize: _getFontSize(),
                      color: Colors.black,
                    ),
                  ),
                  'Apps': Text(
                    'Apps',
                    style: TextStyle(
                      fontSize: _getFontSize(),
                      color: Colors.black,
                    ),
                  ),
                },
                groupValue: _selectedSegment,
                onValueChanged: (value) {
                  setState(() {
                    _selectedSegment = value;
                  });
                },
                selectedColor: Colors.white54,
                unselectedColor: Colors.black12,
                borderColor: Colors.white,
                pressedColor: Colors.purpleAccent.withOpacity(0.4),
              ),
            ),
            const SizedBox(height: 30),
            Text(
              "Seçilen Segment: $_selectedSegment",
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
