3.<p>Extend `Product` with `double rating`, `List<String> tags` and a nullable `String? brand`. Fetch https://dummyjson.com/products?limit=30 and write
`printCatalogueSummary(List<Product>)` that prints how many products have no brand, the best-rated product's title and rating, and every title with its price 
in ₹ using `const double inrPerUnit = 83;`. Run it from a button and submit 'catalogue_app'. Hint: Some products have no `brand` key, so read it with
`json['brand'] as String?` and build tags with `List<String>.from(json['tags'])`.</p>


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

