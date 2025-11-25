import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> app;

  const DetailPage({super.key, required this.app});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(app["name"])),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Icon(app["icon"], size: 100),
              const SizedBox(height: 20),
              Text(app["name"], style: const TextStyle(fontSize: 22)),
              Text("Kategori: ${app["category"]}"),
              Text("Yayın Tarihi: ${app["releaseDate"]}"),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  final Uri url = Uri.parse(app["storeURL"]);
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
                child: const Text("Mağazada Aç"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
