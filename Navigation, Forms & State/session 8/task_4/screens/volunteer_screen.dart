4.<p>Finish 'fest_volunteer' with a 'Save Profile' button that writes the three controller texts back into `savedProfile`, so a reopened form is pre-filled by
`initState`. Test: change the name, press Save, go Back and reopen; then change it again without saving, go Back and reopen. The first saved name must appear. 
Submit the folder.</p>

  
import 'package:flutter/material.dart';

// Saved profile data
Map<String, String> savedProfile = {
  'name': 'Meera Shah',
  'college': 'ABC College',
  'phone': '9876543210',
};

// Counts how many times the form opens
int openCount = 0;

class VolunteerScreen extends StatefulWidget {
  const VolunteerScreen({super.key});

  @override
  State<VolunteerScreen> createState() =>
      _VolunteerScreenState();
}

class _VolunteerScreenState extends State<VolunteerScreen> {
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController collegeController =
      TextEditingController();

  final TextEditingController phoneController =
      TextEditingController();

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _collegeFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();

  String summary = '';
  String message = '';

  int tapCount = 0;

  @override
  void initState() {
    super.initState();

    openCount++;

    // Load previously saved profile
    nameController.text = savedProfile['name'] ?? '';
    collegeController.text = savedProfile['college'] ?? '';
    phoneController.text = savedProfile['phone'] ?? '';
  }

  void showSummary() {
    if (nameController.text.trim().isEmpty ||
        collegeController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      setState(() {
        summary = '';
        message = 'Please fill all three fields';
      });
    } else {
      setState(() {
        summary =
            '${nameController.text.trim()} – '
            '${collegeController.text.trim()} – '
            '${phoneController.text.trim()}';
        message = '';
      });
    }
  }

  void saveProfile() {
    if (nameController.text.trim().isEmpty ||
        collegeController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      setState(() {
        message = 'Please fill all three fields before saving';
        summary = '';
      });
      return;
    }

    // Save controller values into the map
    savedProfile['name'] = nameController.text.trim();
    savedProfile['college'] = collegeController.text.trim();
    savedProfile['phone'] = phoneController.text.trim();

    setState(() {
      message = 'Profile saved successfully!';
      summary = '';
    });
  }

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

  void increaseTapCount() {
    setState(() {
      tapCount++;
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

    debugPrint('VolunteerScreen disposed');

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Volunteer Form'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Form opened $openCount time(s)',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 20),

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
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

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
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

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
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: showSummary,
              child: const Text('Show Summary'),
            ),

            const SizedBox(height: 10),

            // Save Profile button
            ElevatedButton.icon(
              onPressed: saveProfile,
              icon: const Icon(Icons.save),
              label: const Text('Save Profile'),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: clearFields,
              child: const Text('Clear'),
            ),

            const SizedBox(height: 15),

            if (message.isNotEmpty)
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),

            if (summary.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Text(
                  summary,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            const SizedBox(height: 20),

            Text(
              'Tap Count: $tapCount',
              textAlign: TextAlign.center,
            ),

            ElevatedButton.icon(
              onPressed: increaseTapCount,
              icon: const Icon(Icons.touch_app),
              label: const Text('Tap counter'),
            ),
          ],
        ),
      ),
    );
  }
}
