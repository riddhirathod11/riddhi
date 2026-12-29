import 'package:flutter/material.dart';
import '../models/app_user.dart';

class AuthProvider extends ChangeNotifier {

  // Seeded fictional user
  final AppUser _seededUser = AppUser(
    name: 'Kavya Shah',
    email: 'kavya@gmail.com',
    password: '123456',
  );

  AppUser? _currentUser;

  // Current user getter
  AppUser? get currentUser => _currentUser;

  // Login status getter
  bool get isLoggedIn => _currentUser != null;

  // Login function
  bool login(String email, String password) {

    if (email == _seededUser.email &&
        password == _seededUser.password) {

      _currentUser = _seededUser;

      notifyListeners();

      return true;
    }

    return false;
  }

  // Logout function
  void logout() {
    _currentUser = null;

    notifyListeners();
  }
}
