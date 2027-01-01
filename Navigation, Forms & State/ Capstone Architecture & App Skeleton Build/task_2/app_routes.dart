2.<p>Configure named routes in 'fest_hub'. Create `lib/app_routes.dart` with constants for '/splash', '/login' and '/dashboard' and a routes map, and set `initialRoute`
to the splash route. Splash gets a 'Get Started' button to Login, and Login gets a 'Login' button to Dashboard, both using `pushNamed` with the constants. Hint:
`initialRoute` must match a key in `routes` exactly, including the leading slash.</p>

  
import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';

class AppRoutes {
  // Route constants
  static const String splash = '/splash';
  static const String login = '/login';
  static const String dashboard = '/dashboard';

  // Routes map
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    dashboard: (context) => const DashboardScreen(),
  };
}
