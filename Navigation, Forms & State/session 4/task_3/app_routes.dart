import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/events_screen.dart';
import 'screens/event_details_screen.dart';
import 'screens/pass_type_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String events = '/events';
  static const String eventDetails = '/event_details';
  static const String passType = '/pass_type';

  static final Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    events: (context) => const EventsScreen(),
    eventDetails: (context) => const EventDetailsScreen(),
    passType: (context) => const PassTypeScreen(),
  };
}
