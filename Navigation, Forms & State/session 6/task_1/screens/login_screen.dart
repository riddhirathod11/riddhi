
import 'package:flutter/material.dart';
import 'event_registration_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String _email = '';
  String _password = '';

  bool _hidePassword = true;
  int _codeLength = 0;
  bool _isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fest Portal Login'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(
                Icons.event_available,
                size: 80,
                color: Colors.deepPurple,
              ),

              const SizedBox(height: 20),

              const Text(
                'Welcome to Fest Portal',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Form(
                key: _formKey,
                child: Column(
                  children: [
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

                    TextFormField(
                      obscureText: _hidePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _hidePassword = !_hidePassword;
                            });
                          },
                        ),
                      ),
                      onSaved: (value) {
                        _password = value ?? '';
                      },
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          _formKey.currentState!.save();

                          setState(() {
                            _isLoggedIn = true;
                          });
                        },
                        child: const Text('Login'),
                      ),
                    ),
                  ],
                ),
              ),

              if (_isLoggedIn) ...[
                const SizedBox(height: 15),
                Text(
                  'Logged in as $_email',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Password length: ${_password.length}',
                ),
              ],

              const SizedBox(height: 25),

              // Volunteer Code
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Volunteer code (optional)',
                  prefixIcon: Icon(Icons.confirmation_number),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    _codeLength = value.length;
                  });
                },
              ),

              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerLeft,
                child: Text('Code length: $_codeLength'),
              ),

              const SizedBox(height: 20),

              // Navigate to Event Registration Screen
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const EventRegistrationScreen(),
                    ),
                  );
                },
                child: const Text('Register for an event'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
