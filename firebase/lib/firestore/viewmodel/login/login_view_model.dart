import 'package:firebase/firestore/cubit/login_state.dart';
import 'package:firebase/firestore/service/base_servis.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginViewmodel extends Cubit<LoginState> {
  final BaseService _baseService = BaseService();

  LoginViewmodel() : super(const LoginInitial());

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> signIn() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    emit(const LoginLoading());

    if (username.isEmpty || password.isEmpty) {
      emit(const LoginFailure("Kullanıcı adı veya şifre boş olamaz."));
      return;
    }

    try {
      final userData = await _baseService.signInWithFirestore(
        username,
        password,
      );

      if (userData != null) {
        debugPrint("Cubit: Giriş başarılı!");
        emit(const LoginSuccess());
      } else {
        // 3. Başarısız giriş: Failure durumunu yay
        emit(const LoginFailure("Kullanıcı adı veya şifre hatalı."));
      }
    } catch (e) {
      // 4. Hata durumunda Failure durumunu yay
      emit(LoginFailure("Beklenmedik bir hata oluştu: $e"));
    }
  }

  @override
  Future<void> close() {
    usernameController.dispose();
    passwordController.dispose();
    return super.close();
  }
}
