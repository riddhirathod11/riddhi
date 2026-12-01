3.<p>Build `saved_expenses_screen.dart`, opened from a star icon in the AppBar. It lists every row of the `favorites` table with title, ₹ amount, category and saved date, and 
each row has a remove icon that deletes the favorite and refreshes the screen. Test: save 4 expenses, remove 1, restart; 3 remain and the Home stars match. Hint: Use `await 
Navigator.push(...)`, then reload the Home data.</p>

  
import 'package:sqflite/sqflite.dart';
import '../models/expense.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
      DatabaseHelper._privateConstructor();

  Database? _database;

  Future<Database> get database async {
    if (_database != null && _database!.isOpen) {
      return _database!;
    }

    _database = await initDatabase();
    return _database!;
  }

  // Create favorites table
  Future<void> createFavoritesTable(Database db) async {
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        expense_id INTEGER NOT NULL UNIQUE,
        title TEXT NOT NULL,
        amount REAL NOT NULL,
        category TEXT NOT NULL,
        saved_date TEXT NOT NULL
      )
    ''');
  }

  // Initialize database
  Future<Database> initDatabase() async {
    final folder = await getDatabasesPath();
    final path = '$folder/expense_tracker.db';

    return await openDatabase(
      path,
      version: 2,

      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE expenses (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            amount REAL NOT NULL,
            category TEXT NOT NULL,
            date TEXT NOT NULL,
            note TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE categories (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL UNIQUE
          )
        ''');

        await createFavoritesTable(db);
      },

      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await createFavoritesTable(db);
        }
      },
    );
  }

  // Insert expense
  Future<int> insertExpense(Expense e) async {
    final db = await database;

    return await db.insert(
      'expenses',
      e.toMap(),
    );
  }

  // Get expenses
  Future<List<Expense>> getExpenses({
    String? category,
  }) async {
    final db = await database;

    final maps = await db.query(
      'expenses',
      where: category == null ? null : 'category = ?',
      whereArgs: category == null ? null : [category],
      orderBy: 'id DESC',
    );

    return List.generate(
      maps.length,
      (index) => Expense.fromMap(maps[index]),
    );
  }

  // Calculate total
  Future<double> getTotalSpent() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT SUM(amount) AS total FROM expenses',
    );

    return (result.first['total'] as num? ?? 0).toDouble();
  }

  // Update expense
  Future<int> updateExpense(Expense e) async {
    final db = await database;

    final map = e.toMap();
    map.remove('id');

    return await db.update(
      'expenses',
      map,
      where: 'id = ?',
      whereArgs: [e.id],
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

  // Save expense as favorite
  Future<int> addFavorite(Expense e) async {
    final db = await database;

    return await db.insert(
      'favorites',
      {
        'expense_id': e.id,
        'title': e.title,
        'amount': e.amount,
        'category': e.category,
        'saved_date':
            DateTime.now().toIso8601String().substring(0, 10),
      },
      conflictAlgorithm: ConflictAlgorithm.ignore,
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
  Future<Set<int>> getFavoriteExpenseIds() async {
    final db = await database;

    final result = await db.query(
      'favorites',
      columns: ['expense_id'],
    );

    return result
        .map((row) => row['expense_id'] as int)
        .toSet();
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
}

