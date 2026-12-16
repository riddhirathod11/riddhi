1.<p>Build `ProductListScreen` in 'lib/screens/product_list_screen.dart' as a StatefulWidget and make it the home screen of 'catalogue_app'. In `initState` call an 
async helper that runs `fetchProducts()`, stores the result in a `List<Product>` and calls setState. Show the 20 products in a `ListView.builder`, each row a Card with
the thumbnail (`Image.network`), title, price in ₹ (rate 83) and category. Hint: `initState` cannot be `async`, so call a separate `async` method and check `mounted`
before setState.</p>

  
class Product {
  int id;
  String title;
  double price;
  String category;
  String thumbnail;
  double rating;
  List<String> tags;
  String? brand;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.thumbnail,
    required this.rating,
    required this.tags,
    this.brand,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      thumbnail: json['thumbnail'],
      rating: (json['rating'] as num).toDouble(),
      tags: List<String>.from(json['tags']),
      brand: json['brand'] as String?,
    );
  }
}
