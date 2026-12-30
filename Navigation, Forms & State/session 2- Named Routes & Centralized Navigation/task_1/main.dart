1.<p>Finish 'fest_explorer' by adding ScheduleScreen ('/schedule') and SponsorsScreen ('/sponsors'), registered only in `AppRoutes` and opened from two new buttons on 
HomeScreen. Then open all seven routes from the app and add a comment at the end of 'main.dart' listing each route name with PASS or FAIL. Hint: A 'Could not find a 
generator for route' error means the route is missing from the `routes` map or its name is misspelt.</p>

  import 'package:flutter/material.dart';
import 'app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fest Explorer',
      initialRoute: '/',
      routes: AppRoutes.routes,
    );
  }
}

