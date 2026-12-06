Build a multi-screen Flutter app where users enter a food order via a form, view all saved orders in a list, and delete individual entries — with data persisted in 
SQLite so it survives app restarts. (Integrative — navigation, form validation, list UI, and SQLite CRUD combined.)

  

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDB('orders.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE orders (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            item_name TEXT NOT NULL,
            quantity INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  // Insert Order
  Future<int> insertOrder(Map<String, dynamic> order) async {
    final db = await database;

    return await db.insert(
      'orders',
      order,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Fetch All Orders
  Future<List<Map<String, dynamic>>> getOrders() async {
    final db = await database;

    return await db.query(
      'orders',
      orderBy: 'id DESC',
    );
  }

  // Delete Order
  Future<int> deleteOrder(int id) async {
    final db = await database;

    return await db.delete(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
