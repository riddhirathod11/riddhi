3.<p>Add a 'Register' button on EventDetailsScreen that opens a new RegisterScreen ('/register') with a Map as arguments, using the keys 'title' and 'fee'. 
  RegisterScreen must show 'Registering for <title>' and 'Amount to pay: ₹<fee>'. Hint: Cast with `as Map<String, dynamic>`, then use `args['fee'] as int`. 
  Constraint: Send the Map, not the whole Event object.</p>


    import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'screens/events_screen.dart';
import 'screens/event_details_screen.dart';
import 'screens/register_screen.dart';
import 'screens/venue_screen.dart';
import 'screens/help_desk_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String events = '/events';
  static const String eventDetails = '/event_details';
  static const String register = '/register';
  static const String venue = '/venue';
  static const String helpDesk = '/help_desk';

  static final Map<String, WidgetBuilder> routes = {
    home: (context) => const HomeScreen(),
    events: (context) => const EventsScreen(),
    eventDetails: (context) => const EventDetailsScreen(),
    register: (context) => const RegisterScreen(),
    venue: (context) => const VenueScreen(),
    helpDesk: (context) => const HelpDeskScreen(),
  };
}
    
