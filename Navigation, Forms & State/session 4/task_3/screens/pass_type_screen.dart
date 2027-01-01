3.<p>Continue 'fest_explorer' (the version with named routes and Event arguments). Add a PassTypeScreen registered as '/pass_type' with three ElevatedButtons: 'General',
'Workshop' and 'All-Access'. Add a 'Choose Pass' button on EventDetailsScreen that opens it with `await Navigator.pushNamed<String>(...)`, then shows 'Pass chosen: 
<label>'. Each button returns its label with `Navigator.pop(context, label)`. Hint: EventDetailsScreen must become a StatefulWidget; after the await, check `if 
(!mounted) return;` before `setState`. If you missed the earlier sessions, first build Home, Events and Details screens with named routes.</p>

  import 'package:flutter/material.dart';

class PassTypeScreen extends StatelessWidget {
  const PassTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Pass Type'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'General');
              },
              child: const Text('General'),
            ),
            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'Workshop');
              },
              child: const Text('Workshop'),
            ),
            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, 'All-Access');
              },
              child: const Text('All-Access'),
            ),
          ],
        ),
      ),
    );
  }
}

