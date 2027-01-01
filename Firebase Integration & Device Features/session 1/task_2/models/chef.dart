2.<p>Make the chefs in 'homechef_hub' survive an app restart by saving the list with `shared_preferences` as one JSON string (`jsonEncode`), read back with 
`jsonDecode` on launch. Show the line 'Saved on this phone only' under the app bar. Test: add 'Meena Kitchen, Surat', stop and rerun the app (she stays),
then uninstall the app from the emulator and run again (only the 5 starter chefs return). Hint: Give `Chef` a `toMap()` and a `fromMap()`.</p>

  class Chef {
  final String name;
  final String city;
  final String dish;
  final double price;

  Chef({
    required this.name,
    required this.city,
    required this.dish,
    required this.price,
  });

  // Convert Chef object into a Map.
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'city': city,
      'dish': dish,
      'price': price,
    };
  }

  // Convert Map back into a Chef object.
  factory Chef.fromMap(Map<String, dynamic> map) {
    return Chef(
      name: map['name'] as String,
      city: map['city'] as String,
      dish: map['dish'] as String,
      price: (map['price'] as num).toDouble(),
    );
  }
}

