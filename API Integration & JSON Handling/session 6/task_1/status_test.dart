
import 'api_client.dart';

Future<void> main() async {
  final urls = [
    Uri.parse('https://dummyjson.com/http/400'),
    Uri.parse('https://dummyjson.com/http/401'),
    Uri.parse('https://dummyjson.com/http/404'),
    Uri.parse('https://dummyjson.com/http/500'),
  ];

  for (final uri in urls) {
    try {
      await getChecked(uri);
    } on ApiException catch (e) {
      print('Status Code: ${e.statusCode}');
      print('Message: ${e.message}');
      print('-------------------------');
    } catch (e) {
      print('Unexpected error: $e');
    }
  }
}
