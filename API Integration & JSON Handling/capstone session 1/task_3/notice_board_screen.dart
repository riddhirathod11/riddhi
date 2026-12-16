
import 'package:flutter/material.dart';

import 'api_client.dart';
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
  int selectedUserId = 1;
  String selectedTower = 'Tower A';

  List<Notice> notices = [];

  // Keep newly posted notices separately for each tower.
  final Map<int, List<Notice>> postedNotices = {
    1: [],
    2: [],
    3: [],
  };

  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    loadNotices(1);
  }

  Future<void> loadNotices(int userId) async {
    setState(() {
      selectedUserId = userId;
      selectedTower = 'Tower ${String.fromCharCode(64 + userId)}';
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await fetchNotices(userId);

      if (!mounted) return;

      setState(() {
        notices = [
          ...postedNotices[userId]!,
          ...result,
        ];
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
        builder: (context) => NoticeFormScreen(
          userId: selectedUserId,
        ),
      ),
    );

    if (!mounted) return;

    if (newNotice != null) {
      setState(() {
        postedNotices[selectedUserId]!.insert(0, newNotice);
        notices.insert(0, newNotice);
      });
    }
  }

  Widget towerButton(String tower, int userId) {
    final bool isSelected = selectedUserId == userId;

    return OutlinedButton(
      onPressed: isLoading ? null : () => loadNotices(userId),
      style: OutlinedButton.styleFrom(
        backgroundColor:
            isSelected ? Colors.blue : Colors.transparent,
        foregroundColor:
            isSelected ? Colors.white : Colors.blue,
        side: const BorderSide(color: Colors.blue),
      ),
      child: Text(tower),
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
          const SizedBox(height: 12),

          // Tower selection buttons
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            children: [
              towerButton('Tower A', 1),
              towerButton('Tower B', 2),
              towerButton('Tower C', 3),
            ],
          ),

          const SizedBox(height: 12),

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
                              Text(
                                errorMessage!,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () =>
                                    loadNotices(selectedUserId),
                                child: const Text('Try again'),
                              ),
                            ],
                          ),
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
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.notifications,
                                  ),
                                  title: Text(notice.title),
                                  subtitle: Text(notice.body),
                                ),
                              );
                            },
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
