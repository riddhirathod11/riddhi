import 'package:flutter/material.dart';
import '../models/event.dart';
import '../widgets/event_card.dart';

class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  final List<Event> events = const [
    Event(
      title: 'Flutter Developer Meetup',
      date: '10 January 2027',
      venue: 'Surat',
      fee: 200,
    ),

    Event(
      title: 'Music and Dance Festival',
      date: '15 January 2027',
      venue: 'Pune',
      fee: 350,
    ),

    Event(
      title: 'Creative Art Exhibition',
      date: '20 January 2027',
      venue: 'Surat',
      fee: 100,
    ),

    Event(
      title: 'Technology Innovation Fest',
      date: '25 January 2027',
      venue: 'Pune',
      fee: 500,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fest Events'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            children: [
              for (final e in events)
                EventCard(event: e),
            ],
          ),
        ),
      ),
    );
  }
}
