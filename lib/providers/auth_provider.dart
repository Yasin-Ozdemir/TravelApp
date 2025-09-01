import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:travel_app/models/user_singleton.dart';
import 'package:travel_app/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {

  late AuthService _authService;

  User? _user;
  User? get user => _user;

  AuthProvider({required AuthService authService}) {
    _authService = authService;
    _authService.firebaseAuth.authStateChanges().listen((User? user) {
      _user = user;
      checkUser();
      notifyListeners();
    });
  }

  Future<void> login() async {
    try {
     await _authService.loginWithGoogle();
      notifyListeners();
    } catch (e) {
      print("Google ile giriş hatası: $e");
    }
  }

   Future<void> signOut() async {
   await _authService.signOut();
  }

  void checkUser() {
  if (user != null) {
      UserSingleton.instance.uid = user?.uid;
      UserSingleton.instance.fullName = user?.displayName;
      UserSingleton.instance.createdDate = user?.metadata.creationTime;
      UserSingleton.instance.lastSignInDate = user?.metadata.lastSignInTime;

       _authService.checkUserExist(user!);
      }
    }
}
