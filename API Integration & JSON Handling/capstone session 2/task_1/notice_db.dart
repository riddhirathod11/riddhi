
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
            'saved_at': DateTime.now().toIso8601String(),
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
}
