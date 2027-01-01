2.<p>Make 'View Details' send the tapped Event: call `Navigator.pushNamed(context, AppRoutes.eventDetails, arguments: event)`. In EventDetailsScreen read it with
`ModalRoute.of(context)!.settings.arguments as Event` and show title, date, venue and the fee as 'Free' when it is 0, otherwise '₹250' style. Test with the first
and the fourth event. Hint: Read the arguments inside `build`, where `context` is ready.</p>


  import 'package:flutter/material.dart';
import '../models/event.dart';
import '../app_routes.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({
    super.key,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              event.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text('Date: ${event.date}'),
            Text('Venue: ${event.venue}'),
            Text('Fee: ₹${event.fee}'),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.eventDetails,
                  arguments: event,
                );
              },
              child: const Text('View Details'),
            ),
          ],
        ),
      ),
    );
  }
}
