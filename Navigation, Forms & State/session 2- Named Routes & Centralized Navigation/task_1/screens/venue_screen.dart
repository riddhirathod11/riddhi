import 'package:flutter/material.dart';

class VenueScreen extends StatelessWidget {
  const VenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Venue')),
      body: const Center(
        child: Text('Event Venue'),
      ),
    );
  }
}
