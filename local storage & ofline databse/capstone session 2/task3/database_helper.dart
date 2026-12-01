
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/expense.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
      DatabaseHelper._privateConstructor();

  static Database? _database;

  // Get database instance
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  // Initialize database
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'expense_tracker.db');

    return await openDatabase(
      path,
      version: 4,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // Create all tables
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        date TEXT NOT NULL,
        note TEXT,
        synced INTEGER NOT NULL DEFAULT 0,
        updated_at TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        expense_id INTEGER UNIQUE,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        saved_date TEXT NOT NULL
      )
    ''');
  }

  // Upgrade database
  Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 4) {
      await db.execute('''
        ALTER TABLE expenses
        ADD COLUMN synced INTEGER NOT NULL DEFAULT 0
      ''');

      await db.execute('''
        ALTER TABLE expenses
        ADD COLUMN updated_at TEXT
      ''');
    }
  }

  // Insert expense
  Future<int> insertExpense(Expense expense) async {
    final db = await database;

    final data = expense.toMap();

    data['synced'] = 0;
    data['updated_at'] = DateTime.now().toIso8601String();

    return await db.insert(
      'expenses',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all expenses or category-wise expenses
  Future<List<Expense>> getExpenses({
    String? category,
  }) async {
    final db = await database;

    final List<Map<String, dynamic>> result;

    if (category == null) {
      result = await db.query(
        'expenses',
        orderBy: 'id DESC',
      );
    } else {
      result = await db.query(
        'expenses',
        where: 'category = ?',
        whereArgs: [category],
        orderBy: 'id DESC',
      );
    }

    return result.map((e) => Expense.fromMap(e)).toList();
  }

  // Update expense
  Future<int> updateExpense(Expense expense) async {
    final db = await database;

    final data = expense.toMap();

    data.remove('id');

    data['synced'] = 0;
    data['updated_at'] = DateTime.now().toIso8601String();

    return await db.update(
      'expenses',
      data,
      where: 'id = ?',
      whereArgs: [expense.id],
    );
  }

  // Delete expense
  Future<int> deleteExpense(int id) async {
    final db = await database;

    return await db.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Calculate total spent
  Future<double> getTotalSpent() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT SUM(amount) AS total FROM expenses',
    );

    return (result.first['total'] as num? ?? 0).toDouble();
  }

  // Add favorite
  Future<int> addFavorite(Expense expense) async {
    final db = await database;

    return await db.insert(
      'favorites',
      {
        'expense_id': expense.id,
        'title': expense.title,
        'amount': expense.amount,
        'category': expense.category,
        'saved_date': DateTime.now()
            .toIso8601String()
            .substring(0, 10),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Get all favorites
  Future<List<Map<String, dynamic>>> getFavorites() async {
    final db = await database;

    return await db.query(
      'favorites',
      orderBy: 'id DESC',
    );
  }

  // Get favorite expense IDs
  Future<List<int>> getFavoriteExpenseIds() async {
    final db = await database;

    final result = await db.query(
      'favorites',
      columns: ['expense_id'],
    );

    return result
        .map((row) => row['expense_id'] as int)
        .toList();
  }

  // Remove favorite
  Future<int> removeFavorite(int expenseId) async {
    final db = await database;

    return await db.delete(
      'favorites',
      where: 'expense_id = ?',
      whereArgs: [expenseId],
    );
  }

  // Count pending sync expenses
  Future<int> getPendingSyncCount() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) FROM expenses WHERE synced = ?',
      [0],
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  // Simulate sync
  Future<int> simulateSync() async {
    final db = await database;

    return await db.update(
      'expenses',
      {
        'synced': 1,
      },
      where: 'synced = ?',
      whereArgs: [0],
    );
  }
}
