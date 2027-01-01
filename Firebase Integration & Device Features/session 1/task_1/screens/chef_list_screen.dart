import 'package:flutter/material.dart';
import '../models/chef.dart';
import 'add_chef_screen.dart';

class ChefListScreen extends StatefulWidget {
  const ChefListScreen({super.key});

  @override
  State<ChefListScreen> createState() => _ChefListScreenState();
}

class _ChefListScreenState extends State<ChefListScreen> {
  final List<Chef> chefs = [
    Chef(
      name: 'Aarav Patel',
      city: 'Rajkot',
      dish: 'Gujarati Thali',
      price: 180,
    ),
    Chef(
      name: 'Meera Shah',
      city: 'Ahmedabad',
      dish: 'Paneer Butter Masala',
      price: 220,
    ),
    Chef(
      name: 'Kavya Joshi',
      city: 'Surat',
      dish: 'Veg Biryani',
      price: 160,
    ),
    Chef(
      name: 'Rohan Desai',
      city: 'Vadodara',
      dish: 'Dal Dhokli',
      price: 150,
    ),
    Chef(
      name: 'Nisha Mehta',
      city: 'Gandhinagar',
      dish: 'Masala Dosa',
      price: 120,
    ),
  ];

  Future<void> openAddChefScreen() async {
    final Chef? newChef = await Navigator.push<Chef>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddChefScreen(),
      ),
    );

    if (newChef != null) {
      setState(() {
        chefs.add(newChef);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HomeChef Hub'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: chefs.length,
        itemBuilder: (context, index) {
          final chef = chefs[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.restaurant),
              ),
              title: Text(chef.name),
              subtitle: Text(
                '${chef.city}\n'
                'Signature Dish: ${chef.dish}\n'
                'Price: ₹${chef.price.toStringAsFixed(0)} per plate',
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: openAddChefScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add Chef'),
      ),
    );
  }
}
