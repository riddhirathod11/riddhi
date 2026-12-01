2.<p>Prepare for future syncing: raise `version` to 4 and add `synced INTEGER NOT NULL DEFAULT 0` and `updated_at TEXT` to `expenses` in `onUpgrade`
  (`if (oldVersion < 4)`) and in `onCreate`. Add both to `Expense`, and make every insert and update set `synced` to 0 and `updated_at` to the current time.
  Test: add and edit a row and `print` the loaded rows' two values. Hint: `DateTime.now().toIso8601String()` gives the timestamp.</p>

  
class Expense {
  int? id;
  String title;
  double amount;
  String category;
  String date;
  String? note;

  int synced;
  String? updatedAt;

  Expense({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.note,
    this.synced = 0,
    this.updatedAt,
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> map = {
      'title': title,
      'amount': amount,
      'category': category,
      'date': date,
      'note': note,
      'synced': synced,
      'updated_at': updatedAt,
    };

    if (id != null) {
      map['id'] = id;
    }

    return map;
  }

  static Expense fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'] as int?,
      title: map['title'] as String,
      amount: (map['amount'] as num).toDouble(),
      category: map['category'] as String,
      date: map['date'] as String,
      note: map['note'] as String?,
      synced: (map['synced'] as int?) ?? 0,
      updatedAt: map['updated_at'] as String?,
    );
  }
}
