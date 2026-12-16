
import 'api_client.dart';

Future<void> main() async {
  final urls = [
    Uri.parse('https://dummyjson.invalid/products'),
    Uri.parse('https://dummyjson.com/products?delay=5000'),
  ];

  for (final uri in urls) {
    print('Testing: $uri');

    try {
      final response = await getChecked(uri);

      print('Success: ${response.statusCode}');
    } on ApiException catch (e) {
      print('Status Code: ${e.statusCode ?? "Network/Timeout"}');
      print('Error: ${e.message}');
    }

    print('-------------------------');
  }
}
