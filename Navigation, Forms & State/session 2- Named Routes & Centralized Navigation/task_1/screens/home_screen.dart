import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fest Explorer'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.celebration,
                size: 80,
                color: Colors.deepPurple,
              ),

              const SizedBox(height: 15),

              const Text(
                'Welcome to Fest Explorer',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              buildButton(context, 'About', '/about'),
              buildButton(context, 'Events', '/events'),
              buildButton(context, 'Venue', '/venue'),
              buildButton(context, 'Contact', '/contact'),

              // New buttons
              buildButton(context, 'Schedule', '/schedule'),
              buildButton(context, 'Sponsors', '/sponsors'),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButton(
    BuildContext context,
    String title,
    String route,
  ) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: SizedBox(
        width: 220,
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, route);
          },
          child: Text(title),
        ),
      ),
    );
  }
}
