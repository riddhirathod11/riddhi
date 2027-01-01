2.<p>Add an email validator to EventRegistrationScreen: return 'Enter a valid email' unless the text has an '@' and a '.' somewhere after it. Turn on live feedback 
with `autovalidateMode: AutovalidateMode.onUserInteraction` on the Form. Test with 'riya.mehta', 'riya@college' and 'riya@college.edu'; only the last must pass.
Hint: `indexOf` and `lastIndexOf` return -1 when the character is missing.</p>

  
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

          // Show validation while the user types.
          autovalidateMode: AutovalidateMode.onUserInteraction,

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

              // Full Name Field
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

              // Email Field with Validator
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final email = (value ?? '').trim();

                  final atIndex = email.indexOf('@');
                  final dotIndex = email.lastIndexOf('.');

                  if (atIndex == -1 || dotIndex <= atIndex + 1) {
                    return 'Enter a valid email';
                  }

                  return null;
                },
                onSaved: (value) {
                  _email = value?.trim() ?? '';
                },
              ),

              const SizedBox(height: 20),

              // Phone Field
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
