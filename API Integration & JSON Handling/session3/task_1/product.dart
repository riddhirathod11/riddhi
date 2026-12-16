1.<p>Create 'lib/product.dart' in 'catalogue_app' with a `Product` class (`int id`, `String title`, `double price`, `String category`, `String thumbnail`) and a factory 
  constructor `Product.fromJson(Map<String, dynamic> json)`. In 'lib/parse_test.dart', paste the body of 
  https://dummyjson.com/products/1?select=id,title,price,category,thumbnail into a raw triple-quoted String, decode it with `jsonDecode` from `dart:convert`, build a 
`Product` and print its five fields. Hint: Write `(json['price'] as num).toDouble()` because a price can arrive as int or double.</p>

  
class Product {
  int id;
  String title;
  double price;
  String category;
  String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
      thumbnail: json['thumbnail'],
    );
  }
}
