3.<p>Add three OutlinedButtons, 'Tower A', 'Tower B' and 'Tower C', above the list; they load notices for `userId` 1, 2 and 3. Keep the selected tower in a state 
variable, highlight it, show the spinner while loading, and keep notices you posted at the top for every tower. Check that Tower B shows ids 11 to 20 and Tower C
shows ids 21 to 30, then submit 'society_notice_board'. Hint: Query parameter values must be Strings, so use `{'userId': '$userId'}`.</p>


import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_client.dart';
import 'notice.dart';

Future<http.Response> postNotice(
  String title,
  String message,
  int userId,
) async {
  final response = await http.post(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    headers: {
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode({
      'title': title,
      'body': message,
      'userId': userId,
    }),
  );

  return response;
}

Future<List<Notice>> fetchNotices(int userId) async {
  final uri = Uri.https(
    'jsonplaceholder.typicode.com',
    '/posts',
    {'userId': '$userId'},
  );

  final response = await getChecked(uri);

  final List<dynamic> data = jsonDecode(response.body);

  return data.map((item) {
    return Notice.fromJson(item);
  }).toList();
}
