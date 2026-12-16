1.<p>In 'catalogue_app' write 'lib/api_client.dart' with `class ApiException implements Exception` (fields `int? statusCode`, `String message`) and `Future<http.
  Response> getChecked(Uri uri)` that returns the response only for status 200 and otherwise throws an `ApiException` whose message comes from a switch: one friendly
  sentence each for 400, 401, 404 and 500, and a default that includes the code. Make `fetchProducts` and `searchProducts` use it. In 'lib/status_test.dart' print the
    message for https://dummyjson.com/http/400, /http/401, /http/404 and /http/500. Hint: Catch with `on ApiException catch (e)`.</p>


import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int? statusCode;
  final String message;

  ApiException({
    this.statusCode,
    required this.message,
  });

  @override
  String toString() => message;
}

Future<http.Response> getChecked(Uri uri) async {
  final response = await http.get(uri);

  if (response.statusCode == 200) {
    return response;
  }

  final int code = response.statusCode;

  final String errorMessage = switch (code) {
    400 => 'Bad request. Please check your request.',
    401 => 'Unauthorized. Please check your authentication.',
    404 => 'The requested resource was not found.',
    500 => 'Server error. Please try again later.',
    _ => 'Something went wrong. Status code: $code',
  };

  throw ApiException(
    statusCode: code,
    message: errorMessage,
  );
}
