2.<p>Add loading and error states to `NoticeBoardScreen`: a centred `CircularProgressIndicator` while `fetchNotices` runs, and on failure a centred message with a
'Try again' ElevatedButton. Copy 'lib/api_client.dart' from 'catalogue_app' and make `fetchNotices` use `getChecked`. Test with the URL path '/postz' 
(not-found message), the host `jsonplaceholder.invalid` (no-internet message) and the correct URL (10 notices). Hint: If you missed the earlier session,
`getChecked` only needs to throw an `ApiException` for any status other than 200.</p>

  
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
    throw ApiException(
      'Request timed out. Please try again.',
    );
  } on http.ClientException {
    throw ApiException(
      'Network error. Please check your internet connection.',
    );
  }
}
