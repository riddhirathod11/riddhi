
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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = false;

  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
    });

    try {
      List<Product> products = await fetchProducts();

      if (!mounted) return;

      printCatalogueSummary(products);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${products.length} products loaded!'),
        ),
      );
    } catch (e) {
      print('Error: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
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
          onPressed: isLoading ? null : loadProducts,
          child: Text(
            isLoading ? 'Loading...' : 'Load products',
          ),
        ),
      ),
    );
  }
}
