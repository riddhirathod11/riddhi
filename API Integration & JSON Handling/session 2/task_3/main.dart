
import 'package:flutter/material.dart';
import 'product_api.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue App'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                await fetchProductsPage(
                  limit: 5,
                  skip: 0,
                );
              },
              child: const Text('Page 1'),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await fetchProductsPage(
                  limit: 5,
                  skip: 10,
                );
              },
              child: const Text('Page 3'),
            ),
          ],
        ),
      ),
    );
  }
}
