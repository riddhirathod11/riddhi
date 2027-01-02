1.<p>Finish authentication in 'homechef_hub'. After the splash, open '/home' when `FirebaseAuth.instance.currentUser` is not null, otherwise '/login'. Show the signed-in email
in the `ChefListScreen` app bar and add a logout icon that calls `signOut()` and returns to '/login' so the back button cannot return. Test: log in, stop the app completely and
rerun (still logged in), then log out and rerun (login screen). Hint: `Navigator.pushNamedAndRemoveUntil` clears the stack.</p>

  import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(const HomeChefHubApp());
}

class HomeChefHubApp extends StatelessWidget {
  const HomeChefHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HomeChef Hub',
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}


  
