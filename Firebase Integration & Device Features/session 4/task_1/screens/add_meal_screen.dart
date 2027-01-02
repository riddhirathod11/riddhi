1.<p>Create a Firestore database in test mode in your Firebase project (pick a nearby location such as Mumbai, asia-south1), add `cloud_firestore`, and build 
  `AddMealScreen` in 'homechef_hub'. Its form saves one document to the 'meals' collection with `add()`: `title`, `chefName`, `city`, `pricePerPlate` 
  (whole number from 20 to 1000), `isVeg`, `isAvailable` (true) and `createdAt`. Save 5 fictional meals from 3 Indian cities. Hint: `FieldValue.serverTimestamp()` 
  fills `createdAt`; if you see `permission-denied`, the test-mode rules expired, so extend the date in the Rules tab.</p>

    
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddMealScreen extends StatefulWidget {
  const AddMealScreen({super.key});

  @override
  State<AddMealScreen> createState() => _AddMealScreenState();
}

class _AddMealScreenState extends State<AddMealScreen> {
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final chefNameController = TextEditingController();
  final cityController = TextEditingController();
  final priceController = TextEditingController();

  bool isVeg = true;
  bool isSaving = false;

  Future<void> saveMeal() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      await FirebaseFirestore.instance.collection('meals').add({
        'title': titleController.text.trim(),
        'chefName': chefNameController.text.trim(),
        'city': cityController.text.trim(),
        'pricePerPlate': int.parse(priceController.text.trim()),
        'isVeg': isVeg,
        'isAvailable': true,
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Meal added successfully!'),
        ),
      );

      titleController.clear();
      chefNameController.clear();
      cityController.clear();
      priceController.clear();

      setState(() {
        isVeg = true;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save meal: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    chefNameController.dispose();
    cityController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Meal'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const Icon(
                Icons.restaurant_menu,
                size: 65,
                color: Colors.deepOrange,
              ),
              const SizedBox(height: 20),

              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Meal Title',
                  prefixIcon: Icon(Icons.fastfood),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter meal title';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: chefNameController,
                decoration: const InputDecoration(
                  labelText: 'Chef Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter chef name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: cityController,
                decoration: const InputDecoration(
                  labelText: 'City',
                  prefixIcon: Icon(Icons.location_city),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter city';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price Per Plate (₹20–₹1000)',
                  prefixIcon: Icon(Icons.currency_rupee),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final price = int.tryParse(value ?? '');

                  if (price == null) {
                    return 'Enter a whole number';
                  }

                  if (price < 20 || price > 1000) {
                    return 'Price must be between ₹20 and ₹1000';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              SwitchListTile(
                title: const Text('Vegetarian Meal'),
                subtitle: Text(isVeg ? 'Veg' : 'Non-Veg'),
                value: isVeg,
                activeColor: Colors.deepOrange,
                onChanged: (value) {
                  setState(() {
                    isVeg = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isSaving ? null : saveMeal,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white,
                  ),
                  child: isSaving
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text('Save Meal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
