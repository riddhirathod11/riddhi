
import 'package:flutter/material.dart';

import 'screens/chef_list_screen.dart';
import 'screens/firebase_status_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String firebaseStatus = '/firebase-status';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => const ChefListScreen(),
    firebaseStatus: (context) => const FirebaseStatusScreen(),
  };
}
