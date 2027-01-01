2.<p>Create `SplashScreen` as the initial route '/splash' of 'homechef_hub': it shows the app name and a `CircularProgressIndicator` for 2 seconds, then opens 
'/home'. Wrap `Firebase.initializeApp()` in try/catch in `main()`. When it fails, `ChefListScreen` shows a `SnackBar` saying 'Firebase not connected - working
  offline' and the status screen shows a red cross. Test with a constant `simulateFailure = true` that throws inside the try block, then set it back to false. Hint:
`Future.delayed(const Duration(seconds: 2))`.</p>

  
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'firebase_options.dart';

const bool simulateFailure = false;

bool firebaseConnected = false;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    if (simulateFailure) {
      throw Exception('Simulated Firebase failure');
    }

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    firebaseConnected = true;
  } catch (e) {
    firebaseConnected = false;
    debugPrint('Firebase initialization failed: $e');
  }

  runApp(const HomeChefHubApp());
}

class HomeChefHubApp extends StatelessWidget {
  const HomeChefHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HomeChef Hub',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
        ),
      ),
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
