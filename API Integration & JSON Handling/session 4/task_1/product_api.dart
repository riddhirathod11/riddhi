
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product.dart';

const double inrPerUnit = 83;

Future<List<Product>> fetchProducts() async {
  final url = Uri.parse(
    'https://dummyjson.com/products?limit=20',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);

    List<dynamic> products = data['products'];

    return products.map((item) {
      return Product.fromJson(item);
    }).toList();
  } else {
    throw Exception(
      'Failed to load products: ${response.statusCode}',
    );
  }
}

void printCatalogueSummary(List<Product> products) {
  int noBrandCount = products
      .where((product) => product.brand == null)
      .length;

  Product bestProduct = products.first;

  for (var product in products) {
    if (product.rating > bestProduct.rating) {
      bestProduct = product;
    }
  }

  print('========== CATALOGUE SUMMARY ==========');
  print('Total Products: ${products.length}');
  print('Products Without Brand: $noBrandCount');

  print('\nBest Rated Product:');
  print('Title: ${bestProduct.title}');
  print('Rating: ${bestProduct.rating}');

  print('\n========== PRODUCT PRICES ==========');

  for (var product in products) {
    double inrPrice = product.price * inrPerUnit;

    print(
      '${product.title} : ₹${inrPrice.toStringAsFixed(2)}',
    );
  }
}
