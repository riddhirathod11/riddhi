
import 'package:flutter/material.dart';

import 'main.dart';
import 'screens/splash_screen.dart';
import 'screens/chef_list_screen.dart';
import 'screens/firebase_status_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/home';
  static const String firebaseStatus = '/firebase-status';

  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => const SplashScreen(),
      home: (context) => ChefListScreen(
            firebaseConnected: firebaseConnected,
          ),
      firebaseStatus: (context) => FirebaseStatusScreen(
            firebaseConnected: firebaseConnected,
          ),
    };
  }
}
