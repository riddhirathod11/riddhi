2.<p>Extend `getChecked` to stop waiting after 3 seconds with `.timeout(const Duration(seconds: 3))` and to turn a `TimeoutException` and a `SocketException` into 
`ApiException`s with friendly messages. First call https://dummyjson.invalid/products without a catch, paste the raw error into ChatGPT, ask what it means, and word 
your SocketException message from its answer. Test in 'lib/status_test.dart' with that URL and https://dummyjson.com/products?delay=5000. Hint: Import `dart:async` 
and `dart:io`; if `on SocketException` misses it, also catch `http.ClientException`.</p>

  
import 'dart:async';
import 'dart:io';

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
  try {
    final response = await http
        .get(uri)
        .timeout(const Duration(seconds: 3));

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
  } on TimeoutException {
    throw ApiException(
      message: 'Request timed out. Please try again later.',
    );
  } on SocketException {
    throw ApiException(
      message: 'Network error. The server address could not be reached. Please check your internet connection.',
    );
  } on http.ClientException {
    throw ApiException(
      message: 'Network error. The request could not reach the server.',
    );
  }
}
