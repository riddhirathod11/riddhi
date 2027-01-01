import 'package:flutter/material.dart';
import '../app_routes.dart';
import '../models/event.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  String? selectedPass;

  @override
  Widget build(BuildContext context) {
    final event =
        ModalRoute.of(context)!.settings.arguments as Event?;

    if (event == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Event Details')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Go Back'),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            Text('Date: ${event.date}'),
            Text('Venue: ${event.venue}'),
            Text('Fee: ₹${event.fee}'),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () async {
                final String? result =
                    await Navigator.pushNamed<String>(
                  context,
                  AppRoutes.passType,
                );

                if (!mounted) return;

                if (result != null) {
                  setState(() {
                    selectedPass = result;
                  });
                }
              },
              child: const Text('Choose Pass'),
            ),

            const SizedBox(height: 15),

            if (selectedPass != null)
              Text(
                'Pass chosen: $selectedPass',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
