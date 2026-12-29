4.<p>Finish 'fest_hub': show 'Hello, <name>' on DashboardScreen using `context.watch<AuthProvider>().currentUser`, and remove the temporary seeded login. Run five
checks: seeded login, logout, register new user 'Meera', register the same email again, and a wrong password. Add a PASS or FAIL comment to 'main.dart' and submit
the folder. Hint: `currentUser` can be null, so write `currentUser?.name ?? 'Guest'`.</p>

  
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final currentUser =
        context.watch<AuthProvider>().currentUser;

    final name = currentUser?.name ?? 'Guest';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthProvider>().logout();
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.account_circle,
              size: 90,
              color: Colors.deepPurple,
            ),

            const SizedBox(height: 20),

            Text(
              'Hello, $name',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Welcome to Fest Hub!',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: () {
                context.read<AuthProvider>().logout();
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
