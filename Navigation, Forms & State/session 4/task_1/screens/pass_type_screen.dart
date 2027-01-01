import 'package:flutter/material.dart';
import '../models/pass_choice.dart';

class PassTypeScreen extends StatelessWidget {
  const PassTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PassChoice> passes = [
      const PassChoice(name: 'General', price: 100),
      const PassChoice(name: 'Workshop', price: 300),
      const PassChoice(name: 'All-Access', price: 500),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Pass Type'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Choose Your Pass',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            for (final pass in passes)
              Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(pass.name),
                  subtitle: Text('Price: ₹${pass.price}'),
                  trailing: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, pass);
                    },
                    child: const Text('Select'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
