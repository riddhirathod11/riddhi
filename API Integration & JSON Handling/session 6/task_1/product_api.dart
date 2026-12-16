
import 'dart:convert';

import 'api_client.dart';
import 'product.dart';

Future<List<Product>> fetchProducts() async {
  final uri = Uri.https(
    'dummyjson.com',
    '/products',
    {'limit': '20'},
  );

  final response = await getChecked(uri);

  final data = jsonDecode(response.body);

  final List products = data['products'];

  return products.map((item) {
    return Product.fromJson(item);
  }).toList();
}

Future<List<Product>> searchProducts(String query) async {
  final uri = Uri.https(
    'dummyjson.com',
    '/products/search',
    {'q': query},
  );

  final response = await getChecked(uri);

  final data = jsonDecode(response.body);

  final List products = data['products'];

  return products.map((item) {
    return Product.fromJson(item);
  }).toList();
}
