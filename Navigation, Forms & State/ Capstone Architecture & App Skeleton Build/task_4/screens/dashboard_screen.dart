
import 'package:flutter/material.dart';
import '../widgets/section_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VibeFest 2027'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.dashboard,
              size: 65,
            ),

            const SizedBox(height: 10),

            Text(
              'Dashboard Screen',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: 5),

            const Text(
              'Welcome to VibeFest 2027!',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            const SectionCard(
              title: 'Events',
              icon: Icons.event,
            ),

            const SectionCard(
              title: 'My Registrations',
              icon: Icons.assignment,
            ),

            const SectionCard(
              title: 'Schedule',
              icon: Icons.calendar_month,
            ),
          ],
        ),
      ),
    );
  }
}
