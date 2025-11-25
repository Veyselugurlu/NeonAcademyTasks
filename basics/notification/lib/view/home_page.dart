import 'package:flutter/material.dart';
import 'package:notfication/service/notification_service.dart';
import 'package:notfication/view/waiting_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openCodeDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text("ACCESS CODE REQUIRED"),
            content: TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Enter Decryption Code...",
              ),
              keyboardType: TextInputType.text,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text("CANCEL"),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {
                  String code = controller.text.trim();
                  Navigator.pop(ctx);

                  // 15 saniyelik geri sayımı başlat
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) =>
                              WaitingPage(totalSeconds: 15, enteredCode: code),
                    ),
                  );
                },
                child: const Text("ACTIVATE DECRYPTION"),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Uygulama açılır açılmaz bildirim servisini başlatır.
    // Bu, izin isteme mantığını da içerir.
    NotificationService.init();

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
              onPressed: () => _openCodeDialog(context),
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
