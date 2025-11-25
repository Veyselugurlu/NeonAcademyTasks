import 'package:flutter/material.dart';

class TravelEasePage extends StatelessWidget {
  final List destinations = [
    {'name': 'Paris', 'description': 'The city of lights and love.'},
    {
      'name': 'Tokyo',
      'description': 'A bustling metropolis blending tradition and modernity.',
    },
    {'name': 'NewYork', 'description': 'The city that never sleeps.'},
    {'name': 'Paris', 'description': 'The city of lights and love.'},
    {
      'name': 'Tokyo',
      'description': 'A bustling metropolis blending tradition and modernity.',
    },
    {'name': 'NewYork', 'description': 'The city that never sleeps.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Travel Ease'),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: destinations.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemBuilder: (context, index) {
                  final destination = destinations[index];

                  return Card(
                    color: Colors.blueGrey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          destinations[index]['name'] != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    'assets/${destination['name'].toString().toLowerCase()}.jpg',
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                )
                              : Container(),
                          const SizedBox(height: 8),
                          Text(
                            destination['name'] ?? '',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            destination['description'] ?? '',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
