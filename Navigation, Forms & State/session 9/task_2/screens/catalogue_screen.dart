2.<p>Build a CatalogueScreen for 'fest_cart', opened from HomeScreen, with four passes: Day-1 Pass ₹150, Day-2 Pass ₹150, Workshop Pass ₹300 and All-Access Pass ₹500.
Each has an 'Add' ElevatedButton that calls `context.read<CartProvider>().add(pass)`. The AppBar title must read 'Catalogue (N)' and update live. Hint: Use `read`
inside button callbacks and `watch` inside `build`. Constraint: Do not use `setState` anywhere in the project.</p>


  
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/fest_pass.dart';
import '../providers/cart_provider.dart';

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  final List<FestPass> passes = const [
    FestPass(name: 'Day-1 Pass', price: 150),
    FestPass(name: 'Day-2 Pass', price: 150),
    FestPass(name: 'Workshop Pass', price: 300),
    FestPass(name: 'All-Access Pass', price: 500),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Catalogue (${cart.items.length})'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: passes.length,
        itemBuilder: (context, index) {
          final pass = passes[index];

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
              subtitle: Text('₹${pass.price.toStringAsFixed(0)}'),
              trailing: ElevatedButton(
                onPressed: () {
                  context.read<CartProvider>().add(pass);
                },
                child: const Text('Add'),
              ),
            ),
          );
        },
      ),
    );
  }
}

