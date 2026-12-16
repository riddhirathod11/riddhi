
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_client.dart';
import 'notice.dart';

Future<http.Response> postNotice(
  String title,
  String message,
) async {
  final response = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode({
      'title': title,
      'body': message,
      'userId': 1,
    }),
  );

  return response;
}

Future<List<Notice>> fetchNotices(int userId) async {
  final uri = Uri.https(
    'jsonplaceholder.typicode.com',
    '/posts',
    {'userId': userId.toString()},
  );

  final response = await getChecked(uri);

  final List<dynamic> data = jsonDecode(response.body);

  return data.map((item) {
    return Notice.fromJson(item);
  }).toList();
}
