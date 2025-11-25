import 'package:flutter/material.dart';

class ListViewPage extends StatelessWidget {
  ListViewPage({super.key});

  final List<Map<String, String>> _list = [
    {
      "title": "Flutter 4 Released!",
      "description": "The latest version brings new UI tools.",
      "image": "https://picsum.photos/200",
    },
    {
      "title": "AI in Mobile Apps",
      "description": "Developers embrace AI-powered interfaces.",
      "image": "https://picsum.photos/201",
    },
    {
      "title": "New Dart Features",
      "description": "Dart gets performance and syntax upgrades.",
      "image": "https://picsum.photos/202",
    },
    {
      "title": "AI in Mobile Apps",
      "description": "Developers embrace AI-powered interfaces.",
      "image": "https://picsum.photos/201",
    },
    {
      "title": "New Dart Features",
      "description": "Dart gets performance and syntax upgrades.",
      "image": "https://picsum.photos/202",
    },
    {
      "title": "AI in Mobile Apps",
      "description": "Developers embrace AI-powered interfaces.",
      "image": "https://picsum.photos/201",
    },
    {
      "title": "New Dart Features",
      "description": "Dart gets performance and syntax upgrades.",
      "image": "https://picsum.photos/205",
    },
    {
      "title": "AI in Mobile Apps",
      "description": "Developers embrace AI-powered interfaces.",
      "image": "https://picsum.photos/204",
    },
    {
      "title": "New Dart Features",
      "description": "Dart gets performance and syntax upgrades.",
      "image": "https://picsum.photos/203",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "List View Page",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.greenAccent[700],
      ),
      body: ListView.builder(
        itemCount: _list.length,
        itemBuilder: (context, index) {
          final item = _list[index];
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                item["image"]!,
                width: 80,
                fit: BoxFit.cover,
              ),
              title: Text(item["title"]!),
              subtitle: Text(item["description"]!),
            ),
          );
        },
      ),

      backgroundColor: const Color.fromARGB(255, 137, 143, 148),
    );
  }
}
