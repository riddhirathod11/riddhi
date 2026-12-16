
import 'package:flutter/material.dart';

import 'notice.dart';
import 'notice_api.dart';
import 'notice_form_screen.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() =>
      _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  List<Notice> notices = [];

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadNotices();
  }

  Future<void> loadNotices() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await fetchNotices(1);

      if (!mounted) return;

      setState(() {
        notices = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to load notices. Please try again.';
        isLoading = false;
      });
    }
  }

  Future<void> openNoticeForm() async {
    final Notice? newNotice = await Navigator.push<Notice>(
      context,
      MaterialPageRoute(
        builder: (context) => const NoticeFormScreen(),
      ),
    );

    if (!mounted) return;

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

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(errorMessage!),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: loadNotices,
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                )
              : notices.isEmpty
                  ? const Center(
                      child: Text('No notices available'),
                    )
                  : ListView.builder(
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
                                style: const TextStyle(
                                  color: Colors.white,
                                ),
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
