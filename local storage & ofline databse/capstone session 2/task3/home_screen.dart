
import 'package:flutter/material.dart';

import 'models/expense.dart';
import 'database/database_helper.dart';
import 'add_expense_screen.dart';
import 'saved_expenses_screen.dart';
import 'widgets/empty_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Expense> expenses = [];
  Set<int> favoriteIds = {};

  double totalSpent = 0;
  int pendingSyncCount = 0;

  bool isLoading = true;

  String selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  // Load expenses, total and pending sync count
  Future<void> loadExpenses() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await DatabaseHelper.instance.getExpenses(
        category: selectedCategory == 'All'
            ? null
            : selectedCategory,
      );

      final total =
          await DatabaseHelper.instance.getTotalSpent();

      final pendingCount =
          await DatabaseHelper.instance.getPendingSyncCount();

      final favoriteData =
          await DatabaseHelper.instance.getFavoriteExpenseIds();

      // Print syncing values
      for (final expense in data) {
        print(
          'Title: ${expense.title}, '
          'Synced: ${expense.synced}, '
          'Updated At: ${expense.updatedAt}',
        );
      }

      if (!mounted) return;

      setState(() {
        expenses = data;
        totalSpent = total;
        pendingSyncCount = pendingCount;
        favoriteIds = favoriteData.toSet();
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading expenses: $e'),
        ),
      );
    }
  }

  // Add expense screen
  Future<void> addExpense() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddExpenseScreen(),
      ),
    );

    if (result == true) {
      await loadExpenses();
    }
  }

  // Edit expense screen
  Future<void> editExpense(Expense expense) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddExpenseScreen(
          expense: expense,
        ),
      ),
    );

    if (result == true) {
      await loadExpenses();
    }
  }

  // Add or remove favorite
  Future<void> toggleFavorite(Expense expense) async {
    if (expense.id == null) return;

    if (favoriteIds.contains(expense.id)) {
      await DatabaseHelper.instance.removeFavorite(expense.id!);
    } else {
      await DatabaseHelper.instance.addFavorite(expense);
    }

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

    await loadExpenses();
  }

  // Delete expense with undo
  Future<void> removeExpense(Expense expense) async {
    if (expense.id == null) return;

    await DatabaseHelper.instance.deleteExpense(expense.id!);

    await loadExpenses();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted ${expense.title}'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () async {
            await DatabaseHelper.instance.insertExpense(expense);
            await loadExpenses();
          },
        ),
      ),
    );
  }

  // Simulate sync
  Future<void> simulateSync() async {
    await DatabaseHelper.instance.simulateSync();

    await loadExpenses();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sync completed successfully'),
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

      body: Column(
        children: [
          // Total and sync header
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Text(
                  'Total Spent',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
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

                const SizedBox(height: 12),

                // Pending sync label
                Text(
                  'Pending sync: $pendingSyncCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                // Simulate sync button
                ElevatedButton.icon(
                  onPressed: pendingSyncCount == 0
                      ? null
                      : simulateSync,
                  icon: const Icon(Icons.sync),
                  label: const Text('Simulate sync'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),

          // Category filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Filter by category',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'All',
                  child: Text('All'),
                ),
                DropdownMenuItem(
                  value: 'Food',
                  child: Text('Food'),
                ),
                DropdownMenuItem(
                  value: 'Travel',
                  child: Text('Travel'),
                ),
                DropdownMenuItem(
                  value: 'Bills',
                  child: Text('Bills'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedCategory = value;
                  });

                  loadExpenses();
                }
              },
            ),
          ),

          const SizedBox(height: 10),

          // Expense list
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : expenses.isEmpty
                    ? EmptyState(
                        icon: Icons.receipt_long,
                        message: 'No expenses yet',
                        buttonLabel: 'Add expense',
                        onPressed: addExpense,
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

                              title: Text(
                                expense.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              subtitle: Text(
                                '${expense.category} • ${expense.date}',
                              ),

                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '₹${expense.amount.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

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

                                  IconButton(
                                    onPressed: () {
                                      removeExpense(expense);
                                    },
                                    icon: const Icon(
                                      Icons.delete_outline,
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
