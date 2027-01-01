
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/chef.dart';
import 'add_chef_screen.dart';
import 'cloud_plan_screen.dart';

class ChefListScreen extends StatefulWidget {
  const ChefListScreen({super.key});

  @override
  State<ChefListScreen> createState() => _ChefListScreenState();
}

class _ChefListScreenState extends State<ChefListScreen> {
  static const String chefKey = 'saved_chefs';

  bool isLoading = true;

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

  @override
  void initState() {
    super.initState();
    loadChefs();
  }

  // Load chefs from SharedPreferences.
  Future<void> loadChefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString(chefKey);

    if (savedData != null) {
      final List<dynamic> decodedData = jsonDecode(savedData);

      final List<Chef> savedChefs = decodedData.map((item) {
        return Chef.fromMap(
          Map<String, dynamic>.from(item as Map),
        );
      }).toList();

      if (!mounted) return;

      setState(() {
        chefs
          ..clear()
          ..addAll(savedChefs);
        isLoading = false;
      });
    } else {
      await saveChefs();

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  // Save all chefs as one JSON string.
  Future<void> saveChefs() async {
    final prefs = await SharedPreferences.getInstance();

    final String encodedData = jsonEncode(
      chefs.map((chef) => chef.toMap()).toList(),
    );

    await prefs.setString(chefKey, encodedData);
  }

  // Open AddChefScreen and receive new chef.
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

      await saveChefs();
    }
  }

  // Open CloudPlanScreen.
  void openCloudPlanScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CloudPlanScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HomeChef Hub'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: openCloudPlanScreen,
            icon: const Icon(Icons.cloud_outlined),
            tooltip: 'Cloud Plan',
          ),
        ],
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    'Saved on this phone only',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                Expanded(
                  child: ListView.builder(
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
                ),
              ],
            ),

      floatingActionButton: isLoading
          ? null
          : FloatingActionButton.extended(
              onPressed: openAddChefScreen,
              icon: const Icon(Icons.add),
              label: const Text('Add Chef'),
            ),
    );
  }
}
