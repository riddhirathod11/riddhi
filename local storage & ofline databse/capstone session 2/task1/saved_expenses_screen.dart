
import 'package:flutter/material.dart';

import 'database/database_helper.dart';
import 'models/expense.dart';
import 'widgets/empty_state.dart';

class SavedExpensesScreen extends StatefulWidget {
  const SavedExpensesScreen({super.key});

  @override
  State<SavedExpensesScreen> createState() =>
      _SavedExpensesScreenState();
}

class _SavedExpensesScreenState
    extends State<SavedExpensesScreen> {
  List<Map<String, dynamic>> favorites = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      final data = await DatabaseHelper.instance.getFavorites();

      if (!mounted) return;

      setState(() {
        favorites = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading favorites: $e')),
      );
    }
  }

  // Add saved expense again as a new expense
  Future<void> addAgain(Map<String, dynamic> favorite) async {
    final expense = Expense(
      title: favorite['title'] as String,
      amount: (favorite['amount'] as num).toDouble(),
      category: favorite['category'] as String,
      date: DateTime.now().toIso8601String().substring(0, 10),
    );

    await DatabaseHelper.instance.insertExpense(expense);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Added to today'),
      ),
    );
  }

  // Remove saved expense
  Future<void> removeFavorite(int expenseId) async {
    await DatabaseHelper.instance.removeFavorite(expenseId);
    await loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Expenses'),
        centerTitle: true,
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : favorites.isEmpty
              ? EmptyState(
                  icon: Icons.star_border,
                  message: 'No saved expenses yet',
                  buttonLabel: 'Browse expenses',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    final favorite = favorites[index];

                    final int expenseId =
                        favorite['expense_id'] as int;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 8),

                                Expanded(
                                  child: Text(
                                    favorite['title'] as String,
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {
                                    removeFavorite(expenseId);
                                  },
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 5),

                            Text(
                              '₹${favorite['amount']}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              'Category: ${favorite['category']}',
                            ),

                            Text(
                              'Saved date: ${favorite['saved_date']}',
                            ),

                            const SizedBox(height: 10),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  addAgain(favorite);
                                },
                                icon: const Icon(Icons.add),
                                label: const Text('Add again'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
