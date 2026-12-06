
import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'models/food_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Food Bookmarks',

      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
      ),

      initialRoute: '/',

      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
            builder: (context) => const HomeScreen(),
          );
        }

        if (settings.name == '/details') {
          final food = settings.arguments as FoodModel;

          return MaterialPageRoute(
            builder: (context) => DetailScreen(
              food: food,
            ),
          );
        }

        return null;
      },
    );
  }
}
