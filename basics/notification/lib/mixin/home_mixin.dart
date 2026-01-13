import 'package:flutter/material.dart';
import 'package:notfication/view/waiting_page.dart';

mixin HomeMixin {
  void openCodeDialog(BuildContext context) {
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
}