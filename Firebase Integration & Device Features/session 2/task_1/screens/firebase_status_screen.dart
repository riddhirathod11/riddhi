1.<p>Build `FirebaseStatusScreen` in 'homechef_hub', opened by a new app bar icon on `ChefListScreen` through the named route '/firebase-status'. It shows a green 
check, the text 'Connected to' followed by the project ID, and the app ID below it, all read from `Firebase.app().options`. Test: the project ID on screen must match
the one in Project settings of your Firebase console. Hint: `options.projectId` and `options.appId` are plain Strings.</p>


  
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class FirebaseStatusScreen extends StatelessWidget {
  const FirebaseStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FirebaseOptions options = Firebase.app().options;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Status'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 80,
              ),
              const SizedBox(height: 20),
              const Text(
                'Connected to',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              SelectableText(
                options.projectId ?? 'Project ID not available',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Firebase App ID',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              SelectableText(
                options.appId,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

