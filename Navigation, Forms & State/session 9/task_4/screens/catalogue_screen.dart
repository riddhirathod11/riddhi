
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/fest_pass.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Catalogue (${cart.items.length})'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'View Cart',
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: festPasses.length,
        itemBuilder: (context, index) {
          final pass = festPasses[index];

          // Check whether this pass is already in the cart.
          final isAdded = cart.items.contains(pass);

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            child: ListTile(
              leading: const Icon(
                Icons.confirmation_number,
                color: Colors.deepPurple,
                size: 35,
              ),
              title: Text(
                pass.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '₹${pass.price.toStringAsFixed(0)}',
              ),
              trailing: ElevatedButton(
                onPressed: isAdded
                    ? null
                    : () {
                        context.read<CartProvider>().add(pass);
                      },
                child: Text(
                  isAdded ? 'Added' : 'Add',
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
