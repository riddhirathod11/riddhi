3.<p>Add a 'Pending sync: n' label to the Home header, counted with `SELECT COUNT(*) FROM expenses WHERE synced = 0`, and a 'Simulate sync' button that runs 
`db.update` to set `synced` to 1 where it is 0. Test: with 5 rows the label shows 5; after the button it shows 0; after editing one row it shows
1. Constraint: Pass the 0 through `whereArgs`, not inside the SQL string.</p>

  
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

  // Convert Expense object into Map for SQLite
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

  // Convert SQLite Map into Expense object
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

