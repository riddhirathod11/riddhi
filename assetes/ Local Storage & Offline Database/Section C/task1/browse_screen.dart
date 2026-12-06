
import 'package:flutter/material.dart';

import '../models/food_model.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  final List<FoodModel> foods = const [
    FoodModel(
      id: 1,
      name: 'Pizza',
      price: 199,
      description: 'Delicious cheese pizza with fresh vegetables.',
    ),
    FoodModel(
      id: 2,
      name: 'Burger',
      price: 129,
      description: 'Fresh burger with cheese and crispy vegetables.',
    ),
    FoodModel(
      id: 3,
      name: 'Pasta',
      price: 159,
      description: 'Creamy white sauce pasta with herbs.',
    ),
    FoodModel(
      id: 4,
      name: 'Sandwich',
      price: 99,
      description: 'Healthy grilled sandwich with fresh vegetables.',
    ),
    FoodModel(
      id: 5,
      name: 'Dosa',
      price: 89,
      description: 'South Indian crispy dosa with chutney.',
    ),
    FoodModel(
      id: 6,
      name: 'Paneer Roll',
      price: 149,
      description: 'Spicy paneer roll with delicious sauces.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),

      itemCount: foods.length,

      itemBuilder: (context, index) {
        final food = foods[index];

        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 12),

          child: ListTile(
            contentPadding: const EdgeInsets.all(12),

            leading: const CircleAvatar(
              radius: 28,
              backgroundColor: Color(0xFFFFE0B2),
              child: Icon(
                Icons.fastfood,
                color: Colors.deepOrange,
                size: 30,
              ),
            ),

            title: Text(
              food.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            subtitle: Text(
              '₹${food.price.toStringAsFixed(0)}',
              style: const TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),

            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 18,
            ),

            onTap: () {
              Navigator.pushNamed(
                context,
                '/details',
                arguments: food,
              );
            },
          ),
        );
      },
    );
  }
}
