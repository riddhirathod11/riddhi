
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() =>
      _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {

  List<Map<String, dynamic>> orders = [];

  bool isLoading = true;

  // Fetch Orders
  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    try {
      final data = await DatabaseHelper.instance.getOrders();

      if (!mounted) return;

      setState(() {
        orders = data;
        isLoading = false;
      });

    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to load orders'),
        ),
      );
    }
  }

  // Delete Order
  Future<void> deleteOrder(int index) async {

    final deletedOrder = orders[index];
    final orderId = deletedOrder['id'] as int;

    // Immediately remove from UI
    setState(() {
      orders.removeAt(index);
    });

    try {
      final result =
          await DatabaseHelper.instance.deleteOrder(orderId);

      if (result == 0) {
        throw Exception('Order not found');
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order deleted successfully'),
        ),
      );

    } catch (e) {

      // Restore order if deletion fails
      if (!mounted) return;

      setState(() {
        orders.insert(
          index.clamp(0, orders.length),
          deletedOrder,
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to delete order'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
          ),
        ],
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : orders.isEmpty
              ? const Center(
                  child: Text(
                    'No Orders Found!',
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView.builder(
                  itemCount: orders.length,

                  itemBuilder: (context, index) {

                    final order = orders[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      elevation: 3,

                      child: ListTile(
                        leading: const CircleAvatar(
                          backgroundColor: Colors.orange,
                          child: Icon(
                            Icons.restaurant,
                            color: Colors.white,
                          ),
                        ),

                        title: Text(
                          order['item_name'].toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),

                        subtitle: Text(
                          'Quantity: ${order['quantity']}',
                        ),

                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),

                          onPressed: () {
                            deleteOrder(index);
                          },
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
