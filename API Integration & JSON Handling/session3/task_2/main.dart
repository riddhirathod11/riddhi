
import 'package:flutter/material.dart';
import 'product_api.dart';
import 'product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> loadProducts() async {
    try {
      List<Product> products = await fetchProducts();

      print('Total Products: ${products.length}');

      print('\nFirst Product:');
      print('Title: ${products.first.title}');
      print('Price: ${products.first.price}');

      print('\nLast Product:');
      print('Title: ${products.last.title}');
      print('Price: ${products.last.price}');
    } catch (e) {
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue App'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: loadProducts,
          child: const Text('Load products'),
        ),
      ),
    );
  }
}
