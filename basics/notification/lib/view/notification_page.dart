import 'package:flutter/material.dart';
import 'package:notfication/view/waiting_page.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  void _openCodeDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Şifre Girin"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Kod..."),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("İptal"),
          ),
          ElevatedButton(
            onPressed: () {
              String code = controller.text.trim();
              Navigator.pop(ctx);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      WaitingPage(totalSeconds: 15, enteredCode: code),
                ),
              );
            },
            child: const Text("Başlat"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Decrypt Mission")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _openCodeDialog(context),
          child: const Text("Decrypt"),
        ),
      ),
    );
  }
}
