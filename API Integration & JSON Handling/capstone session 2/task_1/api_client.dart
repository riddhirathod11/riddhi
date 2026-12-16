
import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int? statusCode;
  final String message;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

Future<http.Response> getChecked(Uri uri) async {
  try {
    final response = await http
        .get(uri)
        .timeout(const Duration(seconds: 5));

    if (response.statusCode == 200) {
      return response;
    }

    if (response.statusCode == 404) {
      throw ApiException(
        'Not found. Please check the API URL.',
        statusCode: 404,
      );
    }

    throw ApiException(
      'Server error. Status code: ${response.statusCode}',
      statusCode: response.statusCode,
    );
  } on SocketException {
    throw ApiException(
      'No internet connection. Please check your network.',
    );
  } on TimeoutException {
    throw ApiException('Request timed out. Please try again.');
  } on http.ClientException {
    throw ApiException(
      'Network error. Please check your internet connection.',
    );
  }
}
