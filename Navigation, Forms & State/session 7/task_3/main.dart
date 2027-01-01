3.<p>Match the keyboard to each field in 'fest_volunteer': Name uses `TextInputType.name` with `textCapitalization: TextCapitalization.words`, College uses 
`TextInputType.text`, and Phone uses `TextInputType.phone`. When Phone is submitted, close the keyboard with `FocusScope.of(context).unfocus()` and show the
summary automatically. Hint: Move the summary code into one method so the button and Phone can both call it.</p>

  
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Volunteer',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const VolunteerScreen(),
    );
  }
}

class VolunteerScreen extends StatefulWidget {
  const VolunteerScreen({super.key});

  @override
  State<VolunteerScreen> createState() => _VolunteerScreenState();
}

class _VolunteerScreenState extends State<VolunteerScreen> {

  // TextEditingControllers
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController collegeController =
      TextEditingController();

  final TextEditingController phoneController =
      TextEditingController();

  // FocusNodes
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _collegeFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();

  String summary = '';

  // Common method to show summary
  void showSummary() {
    setState(() {
      summary =
          '${nameController.text} – '
          '${collegeController.text} – '
          '${phoneController.text}';
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    collegeController.dispose();
    phoneController.dispose();

    _nameFocus.dispose();
    _collegeFocus.dispose();
    _phoneFocus.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fest Volunteer Registration'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const Text(
              'Volunteer Details',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // Name Field
            TextField(
              controller: nameController,
              focusNode: _nameFocus,
              keyboardType: TextInputType.name,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,

              onSubmitted: (_) {
                _collegeFocus.requestFocus();
              },

              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'Enter your name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 15),

            // College Field
            TextField(
              controller: collegeController,
              focusNode: _collegeFocus,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.next,

              onSubmitted: (_) {
                _phoneFocus.requestFocus();
              },

              decoration: const InputDecoration(
                labelText: 'College',
                hintText: 'Enter your college name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.school),
              ),
            ),

            const SizedBox(height: 15),

            // Phone Field
            TextField(
              controller: phoneController,
              focusNode: _phoneFocus,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,

              onSubmitted: (_) {
                FocusScope.of(context).unfocus();
                showSummary();
              },

              decoration: const InputDecoration(
                labelText: 'Phone',
                hintText: 'Enter your phone number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),

            const SizedBox(height: 25),

            // Show Summary Button
            ElevatedButton(
              onPressed: showSummary,
              child: const Text('Show Summary'),
            ),

            const SizedBox(height: 25),

            // Display Summary
            if (summary.isNotEmpty)
              Text(
                summary,
                textAlign: TextAlign.center,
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


