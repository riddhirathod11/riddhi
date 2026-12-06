
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/food_model.dart';

class BookmarkService extends ChangeNotifier {
  static final BookmarkService instance = BookmarkService._();

  BookmarkService._();

  List<FoodModel> bookmarks = [];

  bool isLoading = false;

  // Fetch Bookmarks
  Future<void> loadBookmarks() async {
    isLoading = true;
    notifyListeners();

    try {
      final data =
          await DatabaseHelper.instance.getBookmarks();

      bookmarks = data
          .map((item) => FoodModel.fromMap(item))
          .toList();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Check Bookmark
  bool isSaved(int id) {
    return bookmarks.any((food) => food.id == id);
  }

  // Add or Remove Bookmark
  Future<bool> toggleBookmark(FoodModel food) async {
    final saved = isSaved(food.id);

    if (saved) {
      await DatabaseHelper.instance.deleteBookmark(food.id);
    } else {
      await DatabaseHelper.instance.insertBookmark(food.toMap());
    }

    await loadBookmarks();

    return !saved;
  }
}
