import 'package:container/widget/custom_textfield.dart';
import 'package:flutter/material.dart';

class TextfieldPage extends StatefulWidget {
  const TextfieldPage({super.key});

  @override
  State<TextfieldPage> createState() => _TextfieldPageState();
}

class _TextfieldPageState extends State<TextfieldPage> {
  final TextEditingController emailController = TextEditingController();

  void validateEmail() {
    final email = emailController.text.trim();
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Geçersiz e-posta formatı!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Textfield Tasks")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomTextField(
              hintText: "ad soyad",
              textColor: Colors.red,
              pleaceHolder: "Ad - Soyad giriniz",
              fontWeight: FontWeight.bold,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => FocusScope.of(context).unfocus(),
            ),
            SizedBox(height: 13),

            CustomTextField(
              controller: emailController,
              hintText: "E-posta Giriniz",
              textColor: Colors.blue,
              fontStyle: FontStyle.italic,
              pleaceHolder: "E-posta Giriniz",
              fontWeight: FontWeight.bold,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => validateEmail(),
            ),
            SizedBox(height: 13),
            CustomTextField(
              hintText: "Telefon Numarası",
              textColor: Colors.green,
              pleaceHolder: "Telefon Numarası giriniz",
              fontWeight: FontWeight.bold,
              decoration: TextDecoration.underline,
              maxLength: 10,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              onPressed: validateEmail,
              child: const Text(
                "E-posta Doğrula",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
