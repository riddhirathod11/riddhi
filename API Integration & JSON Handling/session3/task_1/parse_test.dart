
import 'dart:convert';
import 'product.dart';

void main() {
  // JSON response
  String jsonString = r'''
  {
    "id": 1,
    "title": "Essence Mascara Lash Princess",
    "price": 9.99,
    "category": "beauty",
    "thumbnail": "https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp"
  }
  ''';

  // Convert JSON String into Map
  Map<String, dynamic> jsonData = jsonDecode(jsonString);

  // Create Product object
  Product product = Product.fromJson(jsonData);

  // Print product details
  print('Product ID: ${product.id}');
  print('Title: ${product.title}');
  print('Price: ${product.price}');
  print('Category: ${product.category}');
  print('Thumbnail: ${product.thumbnail}');
}
