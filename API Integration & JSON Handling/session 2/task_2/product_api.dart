2.<p>In 'catalogue_app', add the `http` package with `flutter pub add http`. In 'lib/product_api.dart' write `Future<void> fetchAndPrintProducts()` that sends a GET
request to https://dummyjson.com/products?limit=10 using `http.get(Uri.parse(...))` and prints the status code, the body length and the first 150 characters of the body.
Call it from an ElevatedButton labelled 'Load products' on your home screen and run it on the emulator. Hint: Use `import 'package:http/http.dart' as http;` and `await`
the request. Constraint: Do not decode the JSON yet.</p>

  
import 'package:http/http.dart' as http;

Future<void> fetchAndPrintProducts() async {
  final url = Uri.parse(
    'https://dummyjson.com/products?limit=10',
  );

  final response = await http.get(url);

  print('Status Code: ${response.statusCode}');
  print('Body Length: ${response.body.length}');

  print('First 150 Characters:');
  print(response.body.substring(
    0,
    response.body.length > 150 ? 150 : response.body.length,
  ));
}
