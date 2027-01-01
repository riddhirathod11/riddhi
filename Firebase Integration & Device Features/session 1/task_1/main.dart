import 'package:flutter/material.dart';
import 'screens/chef_list_screen.dart';

void main() {
  runApp(const HomeChefHubApp());
}

class HomeChefHubApp extends StatelessWidget {
  const HomeChefHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HomeChef Hub',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),
      ),
      home: const ChefListScreen(),
    );
  }
}
