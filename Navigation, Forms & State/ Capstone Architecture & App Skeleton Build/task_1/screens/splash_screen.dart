1.<p>Create a new Flutter project named 'fest_hub', the skeleton of your own fictional college-fest app. Inside `lib/` make the folders `screens/`, `widgets/`, 
 `models/` and `providers/`, and put `splash_screen.dart`, `login_screen.dart` and `dashboard_screen.dart` in `screens/`. Each shows its screen name, an Icon and
  your fest's name. Start 'main.dart' with a comment naming your fest and its three screens. Constraint: Splash and Dashboard are StatelessWidgets; Login is a
  StatefulWidget.</p>

  
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VibeFest 2027'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.celebration,
              size: 80,
              color: Colors.deepPurple,
            ),
            SizedBox(height: 20),
            Text(
              'Splash Screen',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Welcome to VibeFest 2027!',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
