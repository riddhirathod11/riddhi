
 // Fest Name: VibeFest 2027
 // Screens: SplashScreen, LoginScreen, DashboardScreen

import 'package:flutter/material.dart';
import 'app_routes.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),

      // Named route configuration
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
