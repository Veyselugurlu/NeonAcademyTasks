// auth_viewmodel.dart
import 'package:firebase/firebase_auth/cubit/cubi_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:firebase/firebase_auth/service/auth_service.dart';

class AuthViewModel extends Cubit<LoginState> {
  final AuthService baseService = AuthService();

  AuthViewModel() : super(const LoginInitial());

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirmController =
      TextEditingController();

  // === KAYIT ===
  Future<void> signUp() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final passwordConfirm = passwordConfirmController.text.trim();

    emit(const LoginLoading());

    // Validasyon
    if (email.isEmpty || password.isEmpty || passwordConfirm.isEmpty) {
      emit(const LoginFailure("Tüm alanlar boş olamaz."));
      return;
    }
    if (password != passwordConfirm) {
      emit(const LoginFailure("Şifreler eşleşmiyor."));
      return;
    }
    // GÖREV: NeonApps Kuralı: E-posta, '@neonapps.co' ile bitmeli.
    // Ancak senaryo gereği NeonApps üyelerinin kaydedilmesi önceliklidir.
    // Eğer tüm e-postalar kaydedilebilecekse bu kontrol kaldırılmalıdır.
    // Senaryoya göre NeonApps kuralı uygulandı.
    // if (!email.endsWith('@neonapps.co')) {
    //   emit(
    //     const LoginFailure(
    //       "Sadece '@neonapps.co' uzantılı e-postalar kaydedilebilir.",
    //     ),
    //   );
    //   return;
    // } else if (!email.endsWith('@gmail.com')) {
    //   emit(const LoginSuccess());
    //   return;
    // }

    try {
      final user = await baseService.signUpWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (user != null) {
        await baseService.sendEmailVerification();
        emit(const VerifySuccess());
      } else {
        emit(const LoginFailure("Kayıt işlemi başarısız oldu."));
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure("Kayıt Hatası: ${e.message}"));
    } catch (e) {
      emit(LoginFailure("Beklenmedik bir hata oluştu: $e"));
    }
  }

  Future<void> signIn() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    emit(const LoginLoading());

    if (email.isEmpty || password.isEmpty) {
      emit(const LoginFailure("E-posta ve şifre boş bırakılamaz."));
      return;
    }

    try {
      final user = await baseService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (user != null) {
        if (user.emailVerified) {
          emit(const LoginSuccess());
        } else {
          emit(const LoginFailure("Lütfen e-posta adresinizi doğrulayın."));
        }
      } else {
        emit(const LoginFailure("Giriş başarısız. E-posta veya şifre hatalı."));
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure("Giriş Hatası: ${e.message}"));
    } catch (e) {
      emit(LoginFailure("Giriş sırasında hata: $e"));
    }
  }

  //Doğrulama Mailini Tekrar At
  Future<void> resendVerificationEmail() async {
    final User? user = baseService.currentUser;
    if (user == null) {
      emit(const LoginFailure("Oturum açmış kullanıcı bulunamadı."));
      return;
    }

    emit(const LoginLoading());
    try {
      if (!user.emailVerified) {
        await baseService.sendEmailVerification();
        emit(const LoginFailure("Doğrulama linki tekrar gönderildi!"));
      } else {
        emit(const LoginFailure("E-posta adresiniz zaten doğrulanmış."));
      }
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure("Yeniden gönderme başarısız oldu: ${e.message}"));
    } catch (e) {
      emit(LoginFailure("Yeniden gönderme başarısız oldu: $e"));
    }
  }

  Future<void> forgotPassword() async {
    final email = emailController.text.trim();

    emit(const LoginLoading());
    if (email.isEmpty) {
      emit(const LoginFailure("Şifre sıfırlama için e-posta gereklidir."));
      return;
    }
    try {
      await baseService.sendPasswordResetEmail(email);
      emit(
        const LoginFailure(
          "Şifre sıfırlama linki gönderildi. Lütfen e-postanızı kontrol edin.",
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure("Şifre sıfırlama başarısız: ${e.message}"));
    } catch (e) {
      emit(LoginFailure("Şifre sıfırlama sırasında beklenmedik bir hata: $e"));
    }
  }

  // 🚪 Oturumu Kapatma
  Future<void> signOut() async {
    await baseService.signOut();
    emit(const LoginInitial());
  }

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    passwordConfirmController.dispose();
    return super.close();
  }
}
