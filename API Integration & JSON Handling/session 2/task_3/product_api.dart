3.<p>Extend 'lib/product_api.dart' with `Future<void> fetchProductsPage({required int limit, required int skip})` that builds the address with
`Uri.https('dummyjson.com', '/products', {'limit': '$limit', 'skip': '$skip'})` and prints the status code and first 60 characters of the body. Add two buttons,
'Page 1' (limit 5, skip 0) and 'Page 3' (limit 5, skip 10), and check the console body starts with `{"products":[{"id":1,` and `{"products":[{"id":11,`.
Hint: Query values must be Strings, so pass '5', not 5.</p>


  
import 'package:http/http.dart' as http;

// Previous API function
Future<void> fetchAndPrintProducts() async {
  final url = Uri.parse(
    'https://dummyjson.com/products?limit=10',
  );

  final response = await http.get(url);

  print('Status Code: ${response.statusCode}');
  print('Body Length: ${response.body.length}');
  print(response.body.substring(
    0,
    response.body.length > 150 ? 150 : response.body.length,
  ));
}

// Pagination API function
Future<void> fetchProductsPage({
  required int limit,
  required int skip,
}) async {
  final url = Uri.https(
    'dummyjson.com',
    '/products',
    {
      'limit': '$limit',
      'skip': '$skip',
    },
  );

  final response = await http.get(url);

  print('\nStatus Code: ${response.statusCode}');
  print('URL: $url');
  print('First 60 Characters:');

  print(response.body.substring(
    0,
    response.body.length > 60 ? 60 : response.body.length,
  ));
}

