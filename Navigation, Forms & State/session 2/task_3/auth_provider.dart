3.<p>Add a RegisterScreen ('/register') opened from a 'New here? Register' TextButton on Login. It has Name, Email and Password fields with validators, 
`TextInputAction.next` focus moving, and disposed focus nodes. Add `register` to AuthProvider: it returns an error text if the email exists, otherwise adds
the user and logs in. Show the error under the form, and on success call `Navigator.pop(context)` so AuthGate shows the Dashboard. Constraint: Keep users in the 
provider's list only.</p>


import 'package:flutter/material.dart';
import '../models/app_user.dart';

class AuthProvider extends ChangeNotifier {

  // Users list with one seeded user
  final List<AppUser> _users = [
    AppUser(
      name: 'Kavya Shah',
      email: 'kavya@gmail.com',
      password: '123456',
    ),
  ];

  AppUser? _currentUser;

  // Getters
  AppUser? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  List<AppUser> get users => List.unmodifiable(_users);

  // Login
  bool login(String email, String password) {

    for (var user in _users) {

      if (user.email.toLowerCase() == email.trim().toLowerCase() &&
          user.password == password) {

        _currentUser = user;

        notifyListeners();

        return true;
      }
    }

    return false;
  }

  // Register
  String? register(
    String name,
    String email,
    String password,
  ) {

    // Check existing email
    for (var user in _users) {

      if (user.email.toLowerCase() == email.trim().toLowerCase()) {
        return 'Email already exists';
      }
    }

    // Create new user
    final newUser = AppUser(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );

    // Add user to list
    _users.add(newUser);

    // Automatically login
    _currentUser = newUser;

    notifyListeners();

    return null;
  }

  // Logout
  void logout() {

    _currentUser = null;

    notifyListeners();
  }
}
