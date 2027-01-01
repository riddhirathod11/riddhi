4.<p>Finish the 'fest_hub' shell. Create a reusable `SectionCard` widget in `lib/widgets/section_card.dart` taking `title` and `icon`, and use it three times on
DashboardScreen for 'Events', 'My Registrations' and 'Schedule'. Run Splash to Login to Dashboard and back with Back, and add a PASS or FAIL comment at the end of
'main.dart'. Constraint: Use Column, Row and Card only; no ListView.</p>

  
import 'package:flutter/material.dart';

class SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const SectionCard({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              icon,
              size: 35,
            ),
            const SizedBox(width: 15),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}


