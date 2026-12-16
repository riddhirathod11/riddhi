2.<p>Add `Future<List<Product>> fetchProducts()` to 'lib/product_api.dart' that calls https://dummyjson.com/products?limit=20, decodes `response.body` and returns a 
`List<Product>` built with `fromJson`. Call it from a button on your home screen and print the list length (it must be 20) and the title and price of the first and 
last product. Hint: The top level of the response is a Map, so read `data['products']` first, then use `.map(...).toList()`. Constraint: Parse by hand; add no package
other than `http`.</p>

  
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product.dart';

Future<List<Product>> fetchProducts() async {
  final url = Uri.parse(
    'https://dummyjson.com/products?limit=20',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);

    List products = data['products'];

    return products
        .map((item) => Product.fromJson(item))
        .toList();
  } else {
    throw Exception('Failed to load products');
  }
}


