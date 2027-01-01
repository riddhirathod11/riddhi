
 // Fest Name: VibeFest 2027
 // Screens: SplashScreen, LoginScreen, DashboardScreen

import 'package:flutter/material.dart';
import 'app_routes.dart';
import 'app_theme.dart';

void main() {
  runApp(const FestHubApp());
}

class FestHubApp extends StatelessWidget {
  const FestHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VibeFest 2027',
      theme: AppTheme.theme,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}

// Navigation Test:
// Splash -> Login -> Dashboard -> Back navigation: PASS
