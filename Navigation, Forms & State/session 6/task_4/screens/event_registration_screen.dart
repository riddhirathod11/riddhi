4.<p>Finish 'fest_forms': after a successful Register press, show a green Text 'Registered: <name>, <phone>', and add a 'Clear form' OutlinedButton that
calls `_formKey.currentState!.reset()` and hides the message. Test with all fields empty (three error messages appear) and with valid data, then submit the
folder. Constraint: Give feedback with Text widgets only; no dialogs or SnackBars.</p>

  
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

  bool _isRegistered = false;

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

              // Email Field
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

                  if (atIndex == -1 ||
                      dotIndex <= atIndex + 1) {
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
                validator: (value) {
                  final phone = (value ?? '').trim();

                  final RegExp phoneRegex =
                      RegExp(r'^[6-9][0-9]{9}$');

                  if (!phoneRegex.hasMatch(phone)) {
                    return 'Enter a valid 10-digit mobile number';
                  }

                  return null;
                },
                onSaved: (value) {
                  _phone = value?.trim() ?? '';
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

                      setState(() {
                        _isRegistered = true;
                      });
                    } else {
                      setState(() {
                        _isRegistered = false;
                      });
                    }
                  },
                  child: const Text('Register'),
                ),
              ),

              const SizedBox(height: 12),

              // Clear Form Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    _formKey.currentState!.reset();

                    setState(() {
                      _isRegistered = false;
                      _fullName = '';
                      _email = '';
                      _phone = '';
                    });
                  },
                  child: const Text('Clear form'),
                ),
              ),

              const SizedBox(height: 15),

              // Registration Success Message
              if (_isRegistered)
                Text(
                  'Registered: $_fullName, $_phone',
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
