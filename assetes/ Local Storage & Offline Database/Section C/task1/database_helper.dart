
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance =
      DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'food_bookmarks.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE bookmarks (
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            price REAL NOT NULL,
            description TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // Insert Bookmark
  Future<int> insertBookmark(
      Map<String, dynamic> food) async {
    final db = await database;

    return await db.insert(
      'bookmarks',
      food,
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  // Get All Bookmarks
  Future<List<Map<String, dynamic>>> getBookmarks() async {
    final db = await database;

    return await db.query(
      'bookmarks',
      orderBy: 'name ASC',
    );
  }

  // Check Bookmark
  Future<bool> isBookmarked(int id) async {
    final db = await database;

    final result = await db.query(
      'bookmarks',
      where: 'id = ?',
      whereArgs: [id],
    );

    return result.isNotEmpty;
  }

  // Delete Bookmark
  Future<int> deleteBookmark(int id) async {
    final db = await database;

    return await db.delete(
      'bookmarks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
