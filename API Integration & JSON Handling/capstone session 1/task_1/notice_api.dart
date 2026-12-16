1.<p>In 'society_notice_board' add `Future<List<Notice>> fetchNotices(int userId)` to 'lib/notice_api.dart': a GET to https://jsonplaceholder.typicode.com/posts with
`userId` as a query parameter built through `Uri.https`, decoded into `Notice` objects. Delete the three hardcoded sample notices from `NoticeBoardScreen` and load 
notices in `initState`, so the screen shows 10 notices, with any notice you post in this session inserted at the top. Hint: If you missed the earlier session, a
  minimal `Notice` has `id`, `title`, `body` and a `fromJson` factory.</p>

  
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<http.Response> postNotice(
  String title,
  String message,
) async {
  final url = Uri.https(
    'jsonplaceholder.typicode.com',
    '/posts',
  );

  final response = await http.post(
    url,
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
  final url = Uri.https(
    'jsonplaceholder.typicode.com',
    '/posts',
    {'userId': userId.toString()},
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);

    return data.map((item) {
      return Notice.fromJson(item);
    }).toList();
  } else {
    throw Exception(
      'Failed to load notices: ${response.statusCode}',
    );
  }
}


