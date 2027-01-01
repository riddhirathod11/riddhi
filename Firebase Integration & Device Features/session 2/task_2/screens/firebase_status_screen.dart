
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class FirebaseStatusScreen extends StatelessWidget {
  final bool firebaseConnected;

  const FirebaseStatusScreen({
    super.key,
    required this.firebaseConnected,
  });

  @override
  Widget build(BuildContext context) {
    final FirebaseOptions? options = firebaseConnected
        ? Firebase.app().options
        : null;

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
              Icon(
                firebaseConnected
                    ? Icons.check_circle
                    : Icons.cancel,
                color: firebaseConnected
                    ? Colors.green
                    : Colors.red,
                size: 80,
              ),
              const SizedBox(height: 20),
              Text(
                firebaseConnected
                    ? 'Connected to'
                    : 'Firebase not connected',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (options != null) ...[
                const SizedBox(height: 12),
                SelectableText(
                  options.projectId ?? 'Project ID not available',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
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
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
