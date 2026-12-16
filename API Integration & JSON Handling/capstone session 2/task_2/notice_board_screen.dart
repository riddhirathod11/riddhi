
import 'package:flutter/material.dart';

import 'api_client.dart';
import 'notice.dart';
import 'notice_api.dart';
import 'notice_db.dart';
import 'notice_form_screen.dart';

class NoticeBoardScreen extends StatefulWidget {
  const NoticeBoardScreen({super.key});

  @override
  State<NoticeBoardScreen> createState() =>
      _NoticeBoardScreenState();
}

class _NoticeBoardScreenState extends State<NoticeBoardScreen> {
  List<Notice> notices = [];
  final List<Notice> postedNotices = [];

  int selectedTower = 1;

  bool isLoading = true;
  String? errorMessage;
  DateTime? offlineSavedAt;

  final NoticeDB noticeDB = NoticeDB();

  @override
  void initState() {
    super.initState();
    loadNotices(1);
  }

  Future<void> loadNotices(int userId) async {
    setState(() {
      selectedTower = userId;
      isLoading = true;
      errorMessage = null;
      offlineSavedAt = null;
    });

    try {
      // Fetch notices from API.
      final result = await fetchNotices(userId);

      // Save successful API results in SQLite.
      await noticeDB.saveTower(userId, result);

      if (!mounted) return;

      setState(() {
        notices = result;
        isLoading = false;
      });
    } on ApiException catch (e) {
      // API failed. Try loading saved notices.
      try {
        final savedNotices = await noticeDB.loadTower(userId);

        if (!mounted) return;

        if (savedNotices.isNotEmpty) {
          final savedDate = await noticeDB.getSavedDate(userId);

          if (!mounted) return;

          setState(() {
            notices = savedNotices;
            offlineSavedAt = savedDate;
            isLoading = false;
          });
        } else {
          setState(() {
            notices = [];
            errorMessage = e.message;
            isLoading = false;
          });
        }
      } catch (dbError) {
        if (!mounted) return;

        setState(() {
          notices = [];
          errorMessage = e.message;
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        notices = [];
        errorMessage = 'Something went wrong. Please try again.';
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
        postedNotices.insert(0, newNotice);
      });
    }
  }

  Widget towerButton(String title, int userId) {
    final bool isSelected = selectedTower == userId;

    return OutlinedButton(
      onPressed: () => loadNotices(userId),
      style: OutlinedButton.styleFrom(
        backgroundColor:
            isSelected ? Colors.blue : Colors.white,
        foregroundColor:
            isSelected ? Colors.white : Colors.blue,
        side: const BorderSide(color: Colors.blue),
      ),
      child: Text(title),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Society Notice Board'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              towerButton('Tower A', 1),
              towerButton('Tower B', 2),
              towerButton('Tower C', 3),
            ],
          ),

          if (offlineSavedAt != null && !isLoading)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.orange.shade100,
              child: Text(
                'Offline: showing notices saved on '
                '${offlineSavedAt!.toLocal().toString().split('.')[0]}',
                style: const TextStyle(
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : errorMessage != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                                size: 50,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                errorMessage!,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () =>
                                    loadNotices(selectedTower),
                                child: const Text('Try again'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(12),
                        children: [
                          // Notices posted by the user stay at the top.
                          ...postedNotices.map((notice) {
                            return Card(
                              color: Colors.green.shade50,
                              child: ListTile(
                                leading: const Icon(
                                  Icons.push_pin,
                                  color: Colors.green,
                                ),
                                title: Text(notice.title),
                                subtitle: Text(notice.body),
                                trailing: const Text('Posted'),
                              ),
                            );
                          }),

                          // API or saved SQLite notices.
                          ...notices.map((notice) {
                            return Card(
                              child: ListTile(
                                leading: const Icon(
                                  Icons.notifications,
                                ),
                                title: Text(notice.title),
                                subtitle: Text(notice.body),
                                trailing: Text('${notice.id}'),
                              ),
                            );
                          }),
                        ],
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openNoticeForm,
        child: const Icon(Icons.add),
      ),
    );
  }
}
