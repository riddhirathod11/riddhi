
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
  List<Expense> _expenses = [];
  Set<int> _favoriteIds = {};

  double _totalSpent = 0;
  int _pendingSyncCount = 0;

  bool _loading = true;
  String? _error;

  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  // Load all Home screen data in one method
  Future<void> _refresh() async {
    _loading = true;
    _error = null;

    List<Expense>? loadedExpenses;
    Set<int>? loadedFavoriteIds;
    double? loadedTotal;
    int? loadedPendingCount;

    String? errorMessage;

    try {
      // Load expenses
      loadedExpenses = await DatabaseHelper.instance.getExpenses(
        category: _selectedCategory == 'All'
            ? null
            : _selectedCategory,
      );

      // Load saved expense IDs
      final favoriteData =
          await DatabaseHelper.instance.getFavoriteExpenseIds();

      loadedFavoriteIds = favoriteData.toSet();

      // Load total spent
      loadedTotal =
          await DatabaseHelper.instance.getTotalSpent();

      // Load pending sync count
      loadedPendingCount =
          await DatabaseHelper.instance.getPendingSyncCount();

      // Print syncing information
      for (final expense in loadedExpenses) {
        print(
          'Title: ${expense.title}, '
          'Synced: ${expense.synced}, '
          'Updated At: ${expense.updatedAt}',
        );
      }
    } catch (e) {
      errorMessage = e.toString();
    }

    if (!mounted) return;

    // Update all Home screen state together
    setState(() {
      if (errorMessage == null) {
        _expenses = loadedExpenses!;
        _favoriteIds = loadedFavoriteIds!;
        _totalSpent = loadedTotal!;
        _pendingSyncCount = loadedPendingCount!;
        _error = null;
      } else {
        _error = errorMessage;
      }

      _loading = false;
    });
  }

  // Open Add Expense screen
  Future<void> _addExpense() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddExpenseScreen(),
      ),
    );

    if (result == true) {
      await _refresh();
    }
  }

  // Open Edit Expense screen
  Future<void> _editExpense(Expense expense) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddExpenseScreen(
          expense: expense,
        ),
      ),
    );

    if (result == true) {
      await _refresh();
    }
  }

  // Add or remove favorite
  Future<void> _toggleFavorite(Expense expense) async {
    if (expense.id == null) return;

    if (_favoriteIds.contains(expense.id)) {
      await DatabaseHelper.instance.removeFavorite(expense.id!);
    } else {
      await DatabaseHelper.instance.addFavorite(expense);
    }

    await _refresh();
  }

  // Open Saved Expenses screen
  Future<void> _openSavedExpenses() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SavedExpensesScreen(),
      ),
    );

    await _refresh();
  }

  // Delete expense with UNDO
  Future<void> _deleteExpense(Expense expense) async {
    if (expense.id == null) return;

    await DatabaseHelper.instance.deleteExpense(expense.id!);

    await _refresh();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted ${expense.title}'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () async {
            await DatabaseHelper.instance.insertExpense(expense);
            await _refresh();
          },
        ),
      ),
    );
  }

  // Simulate sync
  Future<void> _simulateSync() async {
    await DatabaseHelper.instance.simulateSync();

    await _refresh();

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
            onPressed: _openSavedExpenses,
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
                  '₹${_totalSpent.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Pending sync: $_pendingSyncCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                ElevatedButton.icon(
                  onPressed: _pendingSyncCount == 0
                      ? null
                      : _simulateSync,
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
              value: _selectedCategory,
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
                  _selectedCategory = value;
                  _refresh();
                }
              },
            ),
          ),

          const SizedBox(height: 10),

          // Expense list and error handling
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : _error != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                                size: 55,
                              ),

                              const SizedBox(height: 12),

                              const Text(
                                'Something went wrong!',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                _error!,
                                textAlign: TextAlign.center,
                              ),

                              const SizedBox(height: 16),

                              ElevatedButton.icon(
                                onPressed: _refresh,
                                icon: const Icon(Icons.refresh),
                                label: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _expenses.isEmpty
                        ? EmptyState(
                            icon: Icons.receipt_long,
                            message: 'No expenses yet',
                            buttonLabel: 'Add expense',
                            onPressed: _addExpense,
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(12),
                            itemCount: _expenses.length,
                            itemBuilder: (context, index) {
                              final expense = _expenses[index];

                              final isFavorite =
                                  _favoriteIds.contains(expense.id);

                              return Card(
                                margin: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                child: ListTile(
                                  onTap: () {
                                    _editExpense(expense);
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
                                          _toggleFavorite(expense);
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
                                          _deleteExpense(expense);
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
        onPressed: _addExpense,
        child: const Icon(Icons.add),
      ),
    );
  }
}
