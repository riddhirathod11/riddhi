import 'package:flutter/material.dart';

import '../models/event.dart';
import '../models/pass_choice.dart';
import '../app_routes.dart';

import 'pass_type_screen.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({super.key});

  @override
  State<EventDetailsScreen> createState() =>
      _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  PassChoice? selectedPass;

  String registrationStatus = '';

  @override
  Widget build(BuildContext context) {
    final event =
        ModalRoute.of(context)!.settings.arguments as Event?;

    if (event == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Event Details'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('No event selected'),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }

    final int total = event.fee + (selectedPass?.price ?? 0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Details'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Card(
            margin: const EdgeInsets.all(20),
            elevation: 5,

            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,

                children: [
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text('Date: ${event.date}'),
                  Text('Venue: ${event.venue}'),
                  Text('Event Fee: ₹${event.fee}'),

                  const Divider(height: 30),

                  Text(
                    selectedPass == null
                        ? 'No pass selected'
                        : 'Selected Pass: ${selectedPass!.name}',
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Total: ₹$total',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final result =
                            await Navigator.push<PassChoice>(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const PassTypeScreen(),
                          ),
                        );

                        if (!mounted) return;

                        if (result != null) {
                          setState(() {
                            selectedPass = result;
                            registrationStatus = '';
                          });
                        }
                      },
                      child: const Text('Select Pass Type'),
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final bool? result =
                            await Navigator.pushNamed<bool>(
                          context,
                          AppRoutes.register,
                          arguments: {
                            'title': event.title,
                            'total': total,
                          },
                        );

                        if (!mounted) return;

                        setState(() {
                          if (result == true) {
                            registrationStatus =
                                'Registration confirmed';
                          } else if (result == false) {
                            registrationStatus =
                                'Registration cancelled';
                          } else {
                            registrationStatus =
                                'Registration pending';
                          }
                        });
                      },
                      child: const Text('Register'),
                    ),
                  ),

                  const SizedBox(height: 15),

                  if (registrationStatus.isNotEmpty)
                    Center(
                      child: Text(
                        registrationStatus,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ),

                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Back'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
