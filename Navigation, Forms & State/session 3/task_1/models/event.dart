1.<p>Create `lib/models/event.dart` with a class `Event` (final fields `title`, `date`, `venue`, `fee` as an int in ₹), and show four of your own fictional events on
EventsScreen in 'fest_explorer'. Use one reusable `EventCard` widget in `lib/widgets/event_card.dart` with a 'View Details' button; use a fee between ₹0 and ₹500, and
a venue in a city such as Surat or Pune. Hint: Inside `children` you can write `for (final e in events) EventCard(event: e)`. Constraint: Use Column, not ListView.</p>

  class Event {
  final String title;
  final String date;
  final String venue;
  final int fee;

  const Event({
    required this.title,
    required this.date,
    required this.venue,
    required this.fee,
  });
}
