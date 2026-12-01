
import 'package:flutter/material.dart';
import 'models/expense.dart';
import 'database/database_helper.dart';
import 'add_expense_screen.dart';
import 'saved_expenses_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Expense> expenses = [];

  Set<int> favoriteIds = {};

  double totalSpent = 0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  // Load expenses, total and favorites
  Future<void> loadExpenses() async {
    try {
      final data =
          await DatabaseHelper.instance.getExpenses();

      final total =
          await DatabaseHelper.instance.getTotalSpent();

      final ids =
          await DatabaseHelper.instance.getFavoriteExpenseIds();

      if (!mounted) return;

      setState(() {
        expenses = data;
        totalSpent = total;
        favoriteIds = ids;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // Add expense
  Future<void> addExpense() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddExpenseScreen(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await loadExpenses();
    }
  }

  // Edit expense
  Future<void> editExpense(Expense expense) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddExpenseScreen(
          expense: expense,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await loadExpenses();
    }
  }

  // Save or remove favorite
  Future<void> toggleFavorite(Expense expense) async {
    if (expense.id == null) return;

    if (favoriteIds.contains(expense.id)) {
      await DatabaseHelper.instance.removeFavorite(
        expense.id!,
      );
    } else {
      await DatabaseHelper.instance.addFavorite(expense);
    }

    if (!mounted) return;

    await loadExpenses();
  }

  // Open saved expenses screen
  Future<void> openSavedExpenses() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SavedExpensesScreen(),
      ),
    );

    if (!mounted) return;

    await loadExpenses();
  }

  // Delete expense and Undo
  Future<void> removeExpense(Expense expense) async {
    if (expense.id == null) return;

    await DatabaseHelper.instance.deleteExpense(
      expense.id!,
    );

    if (!mounted) return;

    await loadExpenses();

    if (!mounted) return;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted ${expense.title}'),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () async {
            await DatabaseHelper.instance.insertExpense(
              expense,
            );

            if (!mounted) return;

            await loadExpenses();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: openSavedExpenses,
            icon: const Icon(Icons.star),
            tooltip: 'Saved Expenses',
          ),
        ],
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              children: [
                // Total spent
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(12),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Total spent',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '₹${totalSpent.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Expense list
                Expanded(
                  child: expenses.isEmpty
                      ? const Center(
                          child: Text('No expenses found'),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: expenses.length,
                          itemBuilder: (context, index) {
                            final expense = expenses[index];

                            final isFavorite =
                                favoriteIds.contains(expense.id);

                            return Card(
                              margin: const EdgeInsets.only(
                                bottom: 10,
                              ),
                              child: ListTile(
                                onTap: () {
                                  editExpense(expense);
                                },

                                leading: const CircleAvatar(
                                  child: Icon(
                                    Icons.currency_rupee,
                                  ),
                                ),

                                title: Text(expense.title),

                                subtitle: Text(
                                  '${expense.category}\n${expense.date}',
                                ),

                                isThreeLine: true,

                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '₹${expense.amount.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    // Favorite star
                                    IconButton(
                                      onPressed: () {
                                        toggleFavorite(expense);
                                      },
                                      icon: Icon(
                                        isFavorite
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: Colors.amber,
                                      ),
                                    ),

                                    // Delete expense
                                    IconButton(
                                      onPressed: () {
                                        removeExpense(expense);
                                      },
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: addExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
