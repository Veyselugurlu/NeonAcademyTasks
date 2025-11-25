import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

class ViewPage extends StatelessWidget {
  const ViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase Crashlytics View')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Firebase Crashlytics is set up!',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            // view_page.dart (Kritik Alanlar)
            ElevatedButton(
              onPressed: () {
                // Crashlytics'e log gönder
                FirebaseCrashlytics.instance.log(
                  "Kullanıcı, Çökertme butonuna tıkladı!",
                );
                // Fatal Error
                throw Exception(
                  'Chief Developer Challenge: Kasten Oluşturulan Çökme!',
                );
              },
              child: const Text("Start Crashlytics"),
            ),
          ],
        ),
      ),
    );
  }
}
