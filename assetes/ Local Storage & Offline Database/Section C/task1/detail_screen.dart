
import 'package:flutter/material.dart';

import '../models/food_model.dart';
import '../services/bookmark_service.dart';

class DetailScreen extends StatefulWidget {
  final FoodModel food;

  const DetailScreen({
    super.key,
    required this.food,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  bool isSaved = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    checkBookmark();
  }

  // Check Existing Bookmark
  Future<void> checkBookmark() async {
    try {
      final result =
          await BookmarkService.instance.isSaved(widget.food.id)
              ? true
              : await _checkDatabase();

      if (!mounted) return;

      setState(() {
        isSaved = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<bool> _checkDatabase() async {
    final service = BookmarkService.instance;

    await service.loadBookmarks();

    return service.isSaved(widget.food.id);
  }

  // Toggle Bookmark
  Future<void> toggleBookmark() async {
    setState(() {
      isLoading = true;
    });

    try {
      final result =
          await BookmarkService.instance.toggleBookmark(widget.food);

      if (!mounted) return;

      setState(() {
        isSaved = result;
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result
                ? 'Food added to bookmarks!'
                : 'Bookmark removed successfully!',
          ),
        ),
      );

    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Details'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(15),
              ),

              child: const Icon(
                Icons.fastfood,
                size: 90,
                color: Colors.deepOrange,
              ),
            ),

            const SizedBox(height: 25),

            Text(
              'Food Name: ${food.name}',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              'Price: ₹${food.price.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Description:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              food.description,
              style: const TextStyle(fontSize: 16),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 52,

              child: ElevatedButton.icon(
                onPressed: isLoading ? null : toggleBookmark,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),

                icon: Icon(
                  isSaved
                      ? Icons.bookmark_remove
                      : Icons.bookmark_add,
                ),

                label: Text(
                  isLoading
                      ? 'Please wait...'
                      : isSaved
                          ? 'Remove Bookmark'
                          : 'Bookmark',
                  style: const TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
