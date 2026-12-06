Build a Flutter application that lets a user browse a list of food items, bookmark favourites offline using SQLite, and manage those bookmarks from a dedicated 
saved screen — combining named-route navigation, form-based detail interaction, advanced list UI, and local database persistence into a single end-to-end feature

  
class FoodModel {
  final int id;
  final String name;
  final double price;
  final String description;

  const FoodModel({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
    };
  }

  factory FoodModel.fromMap(Map<String, dynamic> map) {
    return FoodModel(
      id: map['id'] as int,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      description: map['description'] as String,
    );
  }
}

