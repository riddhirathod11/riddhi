
import 'package:flutter/material.dart';

import '../services/bookmark_service.dart';
import '../database/database_helper.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {

  final service = BookmarkService.instance;

  @override
  void initState() {
    super.initState();

    // Fetch bookmarks from SQLite
    service.loadBookmarks();
  }

  // Delete Bookmark
  Future<void> deleteBookmark(int id) async {
    try {
      await DatabaseHelper.instance.deleteBookmark(id);

      await service.loadBookmarks();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Bookmark deleted successfully'),
        ),
      );

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to delete bookmark'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return AnimatedBuilder(
      animation: service,

      builder: (context, child) {

        if (service.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (service.bookmarks.isEmpty) {
          return const Center(
            child: Text(
              'No bookmarks saved yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),

          itemCount: service.bookmarks.length,

          itemBuilder: (context, index) {

            final food = service.bookmarks[index];

            return Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),

              child: ListTile(
                contentPadding: const EdgeInsets.all(12),

                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFFFE0B2),
                  child: Icon(
                    Icons.fastfood,
                    color: Colors.deepOrange,
                  ),
                ),

                title: Text(
                  food.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),

                subtitle: Text(
                  'Price: ₹${food.price.toStringAsFixed(0)}',
                ),

                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),

                  onPressed: () {
                    deleteBookmark(food.id);
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}
