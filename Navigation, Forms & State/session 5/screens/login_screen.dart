4.<p>Finish 'fest_forms': give both TextFormFields an `onSaved` that stores their value in `String` fields `_email` and `_password`. The Login button must 
  call `_formKey.currentState!.save()` and then show 'Logged in as <email>' and 'Password length: N' under the button. Test with two different emails,
  a 6-character password and a 10-character password, then submit the folder. Constraint: Never show the password text itself.</p>

    
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Saved form values
  String _email = '';
  String _password = '';

  // Password visibility
  bool _hidePassword = true;

  // Volunteer code length
  int _codeLength = 0;

  // Login result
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

              // Login Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Email Field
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

                    // Password Field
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

                    // Login Button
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

              // Login Result
              if (_isLoggedIn) ...[
                const SizedBox(height: 15),

                Text(
                  'Logged in as $_email',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Password length: ${_password.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],

              const SizedBox(height: 25),

              // Volunteer Code TextField (Outside Form)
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
                child: Text(
                  'Code length: $_codeLength',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
