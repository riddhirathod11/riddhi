2.<p>Connect the database to the board: after every successful \`fetchNotices\`, call \`saveTower\`; when \`fetchNotices\` throws an \`ApiException\` and \`loadTower\`
returns rows, show them under an orange banner 'Offline: showing notices saved on \<date>'. Test: open Tower A and Tower B online, close the app fully, turn on 
airplane mode, reopen and open both (saved data), then Tower C (error with 'Try again'). Hint: Save \`DateTime.now().toIso8601String()\` in \`saved_at\` and read 
it back with \`DateTime.parse\`.\</p>

  
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'notice.dart';

class NoticeDB {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'notices.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notices (
            id INTEGER PRIMARY KEY,
            user_id INTEGER,
            title TEXT,
            body TEXT,
            saved_at TEXT
          )
        ''');
      },
    );

    return _database!;
  }

  Future<void> saveTower(
    int userId,
    List<Notice> notices,
  ) async {
    final db = await database;

    final savedAt = DateTime.now().toIso8601String();

    await db.transaction((txn) async {
      await txn.delete(
        'notices',
        where: 'user_id = ?',
        whereArgs: [userId],
      );

      final batch = txn.batch();

      for (final notice in notices) {
        batch.insert(
          'notices',
          {
            'id': notice.id,
            'user_id': userId,
            'title': notice.title,
            'body': notice.body,
            'saved_at': savedAt,
          },
        );
      }

      await batch.commit(noResult: true);
    });
  }

  Future<List<Notice>> loadTower(int userId) async {
    final db = await database;

    final rows = await db.query(
      'notices',
      where: 'user_id = ?',
      whereArgs: [userId],
    );

    return rows.map((row) {
      return Notice(
        id: row['id'] as int,
        title: row['title'] as String,
        body: row['body'] as String,
      );
    }).toList();
  }

  Future<DateTime?> getSavedDate(int userId) async {
    final db = await database;

    final rows = await db.query(
      'notices',
      columns: ['saved_at'],
      where: 'user_id = ?',
      whereArgs: [userId],
      limit: 1,
    );

    if (rows.isEmpty || rows.first['saved_at'] == null) {
      return null;
    }

    return DateTime.parse(rows.first['saved_at'] as String);
  }
}


