import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String? _currentUserId;
  String? get currentUserId => _currentUserId;

  Future<Map<String, dynamic>?> signInWithFirestore(
    String username,
    String password,
  ) async {
    try {
      final querySnapshot =
          await _firestore
              .collection('user')
              .where('username', isEqualTo: username)
              .where('password', isEqualTo: password)
              .limit(1)
              .get();

      if (querySnapshot.docs.isNotEmpty) {
        final userDoc = querySnapshot.docs.first;
        _currentUserId = userDoc.id;

        debugPrint("Giriş başarılı: ${userDoc.data()['username']}");

        return userDoc.data();
      } else {
        debugPrint("Giriş başarısız: Kullanıcı adı veya şifre hatalı.");
        return null;
      }
    } catch (e) {
      debugPrint("Giriş sırasında beklenmedik hata: $e");
      return null;
    }
  }
}
