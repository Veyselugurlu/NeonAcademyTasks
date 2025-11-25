import 'package:firebase/firebase_auth/cubit/cubi_auth.dart';
import 'package:firebase/firebase_auth/viewmodel/sign_up_auth_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerifyEmailView extends StatelessWidget {
  const VerifyEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<AuthViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('E-posta Doğrulama')),
      body: BlocConsumer<AuthViewModel, LoginState>(
        listener: (context, state) {
          if (state is LoginFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage),
                backgroundColor: Colors.blue,
              ),
            );
          }
        },
        builder: (context, state) {
          final bool isLoading = state is LoginLoading;
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Lütfen e-posta adresinize gönderdiğimiz doğrulama linkini kontrol edin.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed:
                      isLoading
                          ? null
                          : () => viewModel.resendVerificationEmail(),
                  child:
                      isLoading
                          ? const CircularProgressIndicator(strokeWidth: 2)
                          : const Text("Doğrulama Linkini Tekrar Gönder"),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Doğruladım, Giriş Ekranına Git"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
