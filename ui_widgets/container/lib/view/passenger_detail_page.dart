import 'package:container/model/passengers.dart';
import 'package:flutter/material.dart';

class PassengerDetailPage extends StatelessWidget {
  final Passenger passenger;

  const PassengerDetailPage({super.key, required this.passenger});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: Text("${passenger.name} ${passenger.surname}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Card(
              child: Container(
                width: double.infinity,
                child: Column(
                  children: [
                    Text(
                      "Ekip: ${passenger.team}",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "Yaş: ${passenger.age}",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "Memleket: ${passenger.hometown}",
                      style: TextStyle(fontSize: 18),
                    ),
                    Text(
                      "E-posta: ${passenger.mail}",
                      style: TextStyle(fontSize: 18),
                     ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
