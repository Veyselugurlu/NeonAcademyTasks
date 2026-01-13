import 'package:flutter/material.dart';
import 'package:notfication/mixin/home_mixin.dart';

class HomePage extends StatelessWidget with HomeMixin {
  const HomePage({super.key});

  

  @override
  Widget build(BuildContext context) {
    // Uygulama açılır açılmaz bildirim servisini başlatır.
    // Bu, izin isteme mantığını da içerir.

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Agency Secure Terminal",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black87,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.security, size: 80, color: Colors.red),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                backgroundColor: Colors.green,
                textStyle: const TextStyle(fontSize: 18),
              ),
              onPressed: () => openCodeDialog(context),
              child: const Text("DECRYPT MESSAGE"),
            ),
            const SizedBox(height: 40),
            const Text(
              "Warning: Message self-destructs in 15 seconds after activation.",
              style: TextStyle(
                color: Colors.redAccent,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
