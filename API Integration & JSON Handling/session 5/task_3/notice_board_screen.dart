3.<p>Build `NoticeBoardScreen` in 'lib/notice_board_screen.dart' as the home screen: a `Notice` class (`int id`, `String title`, `String body`) with `fromJson`, 
three hardcoded sample notices you type (ids 1 to 3), shown in a ListView. An AppBar '+' button opens `NoticeFormScreen`; after a 201 response, return a `Notice`
built from the response with `Navigator.pop(context, notice)` and insert it at the top. Post two notices and check both appear. Hint: The mock returns id 101 every
time and does not save anything; that is expected.</p>

  
import 'package:flutter/material.dart';
import 'notice_form_screen.dart';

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

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() => _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  final List<Notice> notices = [
    Notice(
      id: 1,
      title: 'Water Supply Notice',
      body: 'Water supply will be unavailable tomorrow morning.',
    ),
    Notice(
      id: 2,
      title: 'Society Meeting',
      body: 'All members are invited to the Sunday society meeting.',
    ),
    Notice(
      id: 3,
      title: 'Cleanliness Drive',
      body: 'Please join the society cleanliness drive this weekend.',
    ),
  ];

  Future<void> openNoticeForm() async {
    final Notice? newNotice = await Navigator.push<Notice>(
      context,
      MaterialPageRoute(
        builder: (context) => const NoticeFormScreen(),
      ),
    );

    if (newNotice != null) {
      setState(() {
        notices.insert(0, newNotice);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Notice added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Society Notice Board'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: openNoticeForm,
            icon: const Icon(Icons.add),
            tooltip: 'Add Notice',
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: notices.length,
        itemBuilder: (context, index) {
          final notice = notices[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue,
                child: Text(
                  '${notice.id}',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(
                notice.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(notice.body),
              ),
            ),
          );
        },
      ),
    );
  }
}
