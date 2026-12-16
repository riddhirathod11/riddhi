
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
  bool isSyncing = false;

  String? errorMessage;
  DateTime? lastSynced;

  final NoticeDB noticeDB = NoticeDB();

  @override
  void initState() {
    super.initState();
    loadTower(1);
  }

  // Load API notices, or saved notices when offline.
  Future<void> loadTower(int userId) async {
    setState(() {
      selectedTower = userId;
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await fetchNotices(userId);

      await noticeDB.saveTower(userId, result);

      final savedDate = await noticeDB.getSavedDate(userId);

      if (!mounted) return;

      setState(() {
        notices = result;
        lastSynced = savedDate;
        isLoading = false;
      });
    } on ApiException catch (e) {
      try {
        final savedNotices = await noticeDB.loadTower(userId);
        final savedDate = await noticeDB.getSavedDate(userId);

        if (!mounted) return;

        if (savedNotices.isNotEmpty) {
          setState(() {
            notices = savedNotices;
            lastSynced = savedDate;
            isLoading = false;
            errorMessage = null;
          });
        } else {
          setState(() {
            notices = [];
            lastSynced = null;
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
        errorMessage = 'Something went wrong. Please try again.';
        isLoading = false;
      });
    }
  }

  // Refresh only the selected tower.
  Future<void> refreshTower() async {
    if (isSyncing || isLoading) return;

    setState(() {
      isSyncing = true;
    });

    try {
      final result = await fetchNotices(selectedTower);

      await noticeDB.saveTower(selectedTower, result);

      final savedDate =
          await noticeDB.getSavedDate(selectedTower);

      if (!mounted) return;

      setState(() {
        notices = result;
        lastSynced = savedDate;
        errorMessage = null;
      });
    } catch (e) {
      if (!mounted) return;

      // Keep old notices and old sync time.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not sync. Showing saved notices.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSyncing = false;
        });
      }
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
      onPressed: () {
        if (!isLoading && !isSyncing) {
          loadTower(userId);
        }
      },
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
        actions: [
          IconButton(
            tooltip: 'Refresh notices',
            onPressed: isLoading || isSyncing
                ? null
                : refreshTower,
            icon: isSyncing
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.refresh),
          ),
        ],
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

          if (lastSynced != null && !isLoading)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                'Last synced: '
                '${TimeOfDay.fromDateTime(lastSynced!.toLocal()).format(context)}',
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

          if (lastSynced != null && !isLoading)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                lastSynced!.toLocal().toString().split('.')[0],
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),

          if (errorMessage == null &&
              lastSynced != null &&
              !isLoading &&
              !isSyncing)
            const SizedBox.shrink(),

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
                                    loadTower(selectedTower),
                                child: const Text('Try again'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView(
                        padding: const EdgeInsets.all(12),
                        children: [
                          // User-posted notices stay at the top.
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

                          // API or SQLite notices.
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
