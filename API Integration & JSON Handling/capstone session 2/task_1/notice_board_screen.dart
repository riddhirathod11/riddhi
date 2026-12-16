1.<p>Run `flutter pub add sqflite path` in 'society_notice_board' and write 'lib/notice_db.dart': open 'notices.db' (version 1) with a `notices` table
(`id INTEGER PRIMARY KEY`, `user_id INTEGER`, `title TEXT`, `body TEXT`, `saved_at TEXT`), plus `saveTower(int userId, List<Notice> notices)`, which 
deletes that tower's old rows then inserts the new ones, and `loadTower(int userId)`. Test from a button: save Tower A, then print the stored row count 
  (it must be 10). Constraint: Pass values through `whereArgs`; never join SQL strings.</p>

  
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
    });

    try {
      final result = await fetchNotices(userId);

      if (!mounted) return;

      setState(() {
        notices = result;
        isLoading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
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

  Future<void> testSaveTowerA() async {
    try {
      final towerANotices = await fetchNotices(1);

      await noticeDB.saveTower(1, towerANotices);

      final storedNotices = await noticeDB.loadTower(1);

      debugPrint(
        'Tower A stored row count: ${storedNotices.length}',
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Tower A saved: ${storedNotices.length} notices',
          ),
        ),
      );
    } catch (e) {
      debugPrint('Database error: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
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

          ElevatedButton(
            onPressed: testSaveTowerA,
            child: const Text('Save Tower A to Database'),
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
