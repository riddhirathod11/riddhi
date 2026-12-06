
import 'package:flutter/material.dart';
import 'screens/place_order_screen.dart';
import 'screens/my_orders_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Saved Orders App',

      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),

      initialRoute: '/',

      routes: {
        '/': (context) => const PlaceOrderScreen(),
        '/orders': (context) => const MyOrdersScreen(),
      },
    );
  }
}
