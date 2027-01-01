2.<p>Update the RegisterScreen ('/register') of 'fest_explorer' to show 'Confirm registration for <title> – ₹<total>?' with 'Confirm' and 'Cancel' buttons that return 
true or false. Send title and total from EventDetailsScreen as a Map argument, and show 'Registration confirmed', 'Registration cancelled' or, when the back arrow
returns null, 'Registration pending'. Test all three outcomes, then submit the 'fest_explorer' folder. Hint: `Navigator.pushNamed<bool>` gives a `bool?`.</p>

import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments
            as Map<String, dynamic>;

    final String title = args['title'] as String;
    final int total = args['total'] as int;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Confirmation'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Card(
          elevation: 5,
          margin: const EdgeInsets.all(20),

          child: Padding(
            padding: const EdgeInsets.all(25),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.app_registration,
                  size: 65,
                  color: Colors.deepPurple,
                ),

                const SizedBox(height: 20),

                Text(
                  'Confirm registration for $title – ₹$total?',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, true);
                      },
                      child: const Text('Confirm'),
                    ),

                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context, false);
                      },
                      child: const Text('Cancel'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
