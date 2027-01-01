1.<p>Continue 'fest_volunteer'. Create a top-level `Map<String, String> savedProfile` with fictional values for 'name', 'college' and 'phone', and fill the three 
controllers from it inside `initState()`, calling `super.initState()` first. Run the app; the three fields must start pre-filled. Hint: A Map lookup is nullable, 
so write `savedProfile['name'] ?? ''`. If you missed the last session, first build a StatefulWidget with three TextEditingControllers.</p>

  
import 'package:flutter/material.dart';

// Top-level Map with fictional volunteer details
Map<String, String> savedProfile = {
  'name': 'Meera Shah',
  'college': 'ABC College',
  'phone': '9876543210',
};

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
  String message = '';

  // Fill controllers from savedProfile
  @override
  void initState() {
    super.initState();

    nameController.text = savedProfile['name'] ?? '';
    collegeController.text = savedProfile['college'] ?? '';
    phoneController.text = savedProfile['phone'] ?? '';
  }

  // Show Summary Method
  void showSummary() {
    if (nameController.text.trim().isEmpty ||
        collegeController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      setState(() {
        summary = '';
        message = 'Please fill all three fields';
      });

      return;
    }

    setState(() {
      summary =
          '${nameController.text.trim()} – '
          '${collegeController.text.trim()} – '
          '${phoneController.text.trim()}';

      message = '';
    });
  }

  // Clear All Fields Method
  void clearFields() {
    nameController.clear();
    collegeController.clear();
    phoneController.clear();

    setState(() {
      summary = '';
      message = '';
    });

    FocusScope.of(context).requestFocus(_nameFocus);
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

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: showSummary,
                  child: const Text('Show Summary'),
                ),

                const SizedBox(width: 12),

                OutlinedButton(
                  onPressed: clearFields,
                  child: const Text('Clear'),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Error Message
            if (message.isNotEmpty)
              Text(
                message,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

            // Summary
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


