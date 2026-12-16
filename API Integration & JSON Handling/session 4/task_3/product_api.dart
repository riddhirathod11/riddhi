3.<p>Add a search TextField at the top of `ProductListScreen` and a function `searchProducts(String query)` in 'lib/product_api.dart' that
calls https://dummyjson.com/products/search, passing `q` through `Uri.https`. Search on `onSubmitted`, show the spinner while loading, and 
for an empty result show a centred search-off icon with 'No products found for "<query>"'. Test with 'phone', 'laptop' and 'zzzz', then submit
'catalogue_app'. Hint: An empty search returns `{"products":[],...}`, not an error, so check `isEmpty`.</p>


  
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'product.dart';

const double inrPerUnit = 83;

// Fetch 20 products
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
    throw Exception('Failed to load products');
  }
}

// Search products
Future<List<Product>> searchProducts(String query) async {
  final url = Uri.https(
    'dummyjson.com',
    '/products/search',
    {'q': query},
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);

    List<dynamic> products = data['products'];

    return products.map((item) {
      return Product.fromJson(item);
    }).toList();
  } else {
    throw Exception('Search failed');
  }
}

// Catalogue summary
void printCatalogueSummary(List<Product> products) {
  int noBrandCount = products
      .where((product) => product.brand == null)
      .length;

  if (products.isEmpty) return;

  Product bestProduct = products.first;

  for (var product in products) {
    if (product.rating > bestProduct.rating) {
      bestProduct = product;
    }
  }

  print('Total Products: ${products.length}');
  print('Products Without Brand: $noBrandCount');
  print('Best Product: ${bestProduct.title}');
  print('Rating: ${bestProduct.rating}');

  for (var product in products) {
    print(
      '${product.title}: ₹${(product.price * inrPerUnit).toStringAsFixed(2)}',
    );
  }
}

