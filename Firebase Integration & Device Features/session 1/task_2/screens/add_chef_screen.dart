import 'package:flutter/material.dart';

import '../models/chef.dart';

class AddChefScreen extends StatefulWidget {
  const AddChefScreen({super.key});

  @override
  State<AddChefScreen> createState() => _AddChefScreenState();
}

class _AddChefScreenState extends State<AddChefScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController dishController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  void addChef() {
    final name = nameController.text.trim();
    final city = cityController.text.trim();
    final dish = dishController.text.trim();
    final price = double.tryParse(priceController.text.trim());

    if (name.isEmpty ||
        city.isEmpty ||
        dish.isEmpty ||
        price == null ||
        price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid chef details.'),
        ),
      );
      return;
    }

    final newChef = Chef(
      name: name,
      city: city,
      dish: dish,
      price: price,
    );

    Navigator.pop(context, newChef);
  }

  @override
  void dispose() {
    nameController.dispose();
    cityController.dispose();
    dishController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Chef'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Chef Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: cityController,
              decoration: const InputDecoration(
                labelText: 'City',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_city),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: dishController,
              decoration: const InputDecoration(
                labelText: 'Signature Dish',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.restaurant_menu),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Price per Plate (₹)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.currency_rupee),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: addChef,
                icon: const Icon(Icons.add),
                label: const Text('Add Chef'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
