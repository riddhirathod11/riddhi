
import 'package:flutter/material.dart';

import '../api_client.dart';
import '../product.dart';
import '../product_api.dart';
import '../product_cache.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() =>
      _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> products = [];

  bool isLoading = true;
  String? errorMessage;
  String searchQuery = '';

  DateTime? lastUpdated;
  DateTime? offlineSavedAt;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts({bool forceRefresh = false}) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
      offlineSavedAt = null;
    });

    try {
      List<Product> result;

      if (searchQuery.isEmpty) {
        result = await fetchProducts();
      } else {
        result = await searchProducts(
          searchQuery,
          forceRefresh: forceRefresh,
        );
      }

      if (!mounted) return;

      setState(() {
        products = result;
        isLoading = false;
        lastUpdated = DateTime.now();
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      final normalizedQuery = searchQuery.trim().toLowerCase();
      final cachedResult = normalizedQuery.isEmpty
          ? null
          : ProductCache.cache[normalizedQuery];

      if (cachedResult != null) {
        setState(() {
          products = cachedResult.products;
          offlineSavedAt = cachedResult.savedAt;
          errorMessage = null;
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = e.message;
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Something went wrong. Please try again.';
        isLoading = false;
      });
    }
  }

  void searchProductsByQuery(String query) {
    searchQuery = query.trim();
    loadProducts();
  }

  Widget buildErrorScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 75,
              color: Colors.red,
            ),
            const SizedBox(height: 15),
            Text(
              errorMessage ?? 'Something went wrong.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => loadProducts(
                forceRefresh: searchQuery.isNotEmpty,
              ),
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final updatedTime = lastUpdated == null
        ? null
        : TimeOfDay.fromDateTime(lastUpdated!).format(context);

    final offlineTime = offlineSavedAt == null
        ? null
        : TimeOfDay.fromDateTime(offlineSavedAt!).format(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Catalogue'),
        actions: [
          IconButton(
            tooltip: 'Refresh products',
            icon: const Icon(Icons.refresh),
            onPressed: isLoading
                ? null
                : () => loadProducts(forceRefresh: true),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onSubmitted: searchProductsByQuery,
            ),
          ),

          if (updatedTime != null && offlineSavedAt == null)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Updated at $updatedTime',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),
            ),

          if (offlineSavedAt != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.cloud_off,
                    color: Colors.deepOrange,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Offline: showing results saved at $offlineTime',
                      style: const TextStyle(
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : errorMessage != null
                    ? buildErrorScreen()
                    : products.isEmpty
                        ? const Center(
                            child: Text('No products found'),
                          )
                        : ListView.builder(
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              final product = products[index];

                              return Card(
                                margin: const EdgeInsets.all(10),
                                child: ListTile(
                                  leading: Image.network(
                                    product.thumbnail,
                                    width: 55,
                                    height: 55,
                                    fit: BoxFit.cover,
                                    errorBuilder: (
                                      context,
                                      error,
                                      stackTrace,
                                    ) {
                                      return const Icon(
                                        Icons.image_not_supported,
                                      );
                                    },
                                  ),
                                  title: Text(product.title),
                                  subtitle: Text(
                                    '₹${(product.price * 83).toStringAsFixed(2)}\n'
                                    '${product.category} | ⭐ ${product.rating}',
                                  ),
                                  isThreeLine: true,
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
