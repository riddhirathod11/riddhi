3.<p>Make `ProductListScreen` show failures: when `fetchProducts` or `searchProducts` throws an `ApiException`, replace the list with a centred error icon, the 
exception's message and a 'Try again' ElevatedButton that reloads the same query. Test by temporarily changing the host in `fetchProducts` to `dummyjson.invalid`, 
then back to `dummyjson.com` and tapping 'Try again'. Submit 'catalogue_app'. Hint: Keep an `errorMessage` String? in state and clear it before each new request.</p>


import 'package:flutter/material.dart';

import '../api_client.dart';
import '../product.dart';
import '../product_api.dart';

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

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      List<Product> result;

      if (searchQuery.isEmpty) {
        result = await fetchProducts();
      } else {
        result = await searchProducts(searchQuery);
      }

      if (!mounted) return;

      setState(() {
        products = result;
        isLoading = false;
      });
    } on ApiException catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.message;
        isLoading = false;
      });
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
              style: const TextStyle(
                fontSize: 16,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: loadProducts,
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Catalogue'),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onSubmitted: searchProductsByQuery,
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
