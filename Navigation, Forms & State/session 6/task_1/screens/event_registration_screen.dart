1.<p>Continue 'fest_forms' by adding an EventRegistrationScreen, opened from a 'Register for an event' TextButton on LoginScreen. Its Form has Full name, Email and 
  Phone `TextFormField`s. The name validator returns 'Name must be at least 3 characters' when the trimmed text is shorter than 3, otherwise null. A 'Register' button
  calls `validate()` and shows 'Registration accepted' only when it returns true. Hint: If you missed the last session, first build one screen with a Form and a button.
  </p>

  
import 'package:flutter/material.dart';

class EventRegistrationScreen extends StatefulWidget {
  const EventRegistrationScreen({super.key});

  @override
  State<EventRegistrationScreen> createState() =>
      _EventRegistrationScreenState();
}

class _EventRegistrationScreenState
    extends State<EventRegistrationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String _fullName = '';
  String _email = '';
  String _phone = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Event Registration'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(
                Icons.event_available,
                size: 75,
                color: Colors.deepPurple,
              ),

              const SizedBox(height: 20),

              const Text(
                'Register for an Event',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              // Full Name
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if ((value ?? '').trim().length < 3) {
                    return 'Name must be at least 3 characters';
                  }
                  return null;
                },
                onSaved: (value) {
                  _fullName = value?.trim() ?? '';
                },
              ),

              const SizedBox(height: 20),

              // Email
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  _email = value ?? '';
                },
              ),

              const SizedBox(height: 20),

              // Phone
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone',
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  _phone = value ?? '';
                },
              ),

              const SizedBox(height: 20),

              // Register Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Registration accepted'),
                        ),
                      );
                    }
                  },
                  child: const Text('Register'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
