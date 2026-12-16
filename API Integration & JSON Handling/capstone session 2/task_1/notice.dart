
class Notice {
  final int id;
  final String title;
  final String body;

  Notice({
    required this.id,
    required this.title,
    required this.body,
  });

  factory Notice.fromJson(Map<String, dynamic> json) {
    return Notice(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
