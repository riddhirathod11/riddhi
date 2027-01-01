1.<p>Build a Flutter project named 'homechef_hub' for a fictional home-chef marketplace. Its home screen, `ChefListScreen`, lists at least 5 fictional chefs
(name, city, signature dish, ₹ price per plate) from an in-memory `List<Chef>`. A button opens `AddChefScreen` (name, dish, price fields) and returns the new 
chef to the list with `Navigator.pop`. Constraint: Do not save anything yet and do not add any new package.</p>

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
}
