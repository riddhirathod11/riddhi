import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/about_screen.dart';
import 'screens/events_screen.dart';
import 'screens/venue_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/sponsors_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const HomeScreen(),
    '/about': (context) => const AboutScreen(),
    '/events': (context) => const EventsScreen(),
    '/venue': (context) => const VenueScreen(),
    '/contact': (context) => const ContactScreen(),
    '/schedule': (context) => const ScheduleScreen(),
    '/sponsors': (context) => const SponsorsScreen(),
  };
}
