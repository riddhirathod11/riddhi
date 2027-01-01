3.<p>Add `CloudPlanScreen` to 'homechef_hub', opened from an app bar icon. It is a `ListView` of exactly 6 cards, one per feature: user sign-up and login, one chef
list shared by all phones, live order status, chef profile photo, favourites that work offline, and order history per customer. Each card shows an icon and a coloured 
`Chip` naming your best fit: Firebase Authentication, Firestore, Cloud Storage or Local storage. Tapping a card shows your own one-line reason in a `Text` at the bottom.
Test it on the emulator.</p>

  
import 'package:flutter/material.dart';

class CloudPlanScreen extends StatefulWidget {
  const CloudPlanScreen({super.key});

  @override
  State<CloudPlanScreen> createState() => _CloudPlanScreenState();
}

class _CloudPlanScreenState extends State<CloudPlanScreen> {
  String selectedReason = 'Tap any feature card to see why this technology is recommended.';

  final List<Map<String, dynamic>> features = [
    {
      'title': 'User Sign-up and Login',
      'icon': Icons.account_circle,
      'technology': 'Firebase Authentication',
      'color': Colors.blue,
      'reason': 'Firebase Authentication securely manages customer and chef accounts.',
    },
    {
      'title': 'One Shared Chef List',
      'icon': Icons.restaurant_menu,
      'technology': 'Firestore',
      'color': Colors.orange,
      'reason': 'Firestore keeps chef information synchronized across all customer phones.',
    },
    {
      'title': 'Live Order Status',
      'icon': Icons.local_shipping,
      'technology': 'Firestore',
      'color': Colors.green,
      'reason': 'Firestore can update order status in real time for customers and chefs.',
    },
    {
      'title': 'Chef Profile Photo',
      'icon': Icons.add_a_photo,
      'technology': 'Cloud Storage',
      'color': Colors.purple,
      'reason': 'Cloud Storage stores chef profile images and makes them available online.',
    },
    {
      'title': 'Offline Favourites',
      'icon': Icons.favorite,
      'technology': 'Local storage',
      'color': Colors.red,
      'reason': 'Local storage keeps favourite chefs accessible without an internet connection.',
    },
    {
      'title': 'Customer Order History',
      'icon': Icons.history,
      'technology': 'Firestore',
      'color': Colors.teal,
      'reason': 'Firestore stores customer-specific orders that can be retrieved later.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cloud Plan'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: features.length,
              itemBuilder: (context, index) {
                final feature = features[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: Icon(
                      feature['icon'] as IconData,
                      size: 35,
                      color: feature['color'] as Color,
                    ),
                    title: Text(
                      feature['title'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Chip(
                        label: Text(
                          feature['technology'] as String,
                        ),
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        selectedReason = feature['reason'] as String;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          // Selected feature explanation
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Text(
              selectedReason,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
