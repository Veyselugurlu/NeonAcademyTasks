import 'package:flutter/material.dart';

class HarryStackPage extends StatelessWidget {
  const HarryStackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Harry'nin Stack Page'i"), centerTitle: true),
      body: SafeArea(
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              double width = constraints.maxWidth * 0.7;
              double height = 80;
              return Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 0,
                    child: buildSpellCard("Expelliramus", width, height),
                  ),
                  Positioned(
                    top: 60,
                    child: buildSpellCard("Stupefy", width, height),
                  ),
                  Positioned(
                    top: 120,
                    child: buildSpellCard("Protego", width, height),
                  ),
                  Positioned(
                    top: 180,
                    child: buildSpellCard("Lumos", width, height),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget buildSpellCard(String spell, double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.amberAccent,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(2, 2)),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        spell,
        style: TextStyle(
          color: Colors.blue,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
