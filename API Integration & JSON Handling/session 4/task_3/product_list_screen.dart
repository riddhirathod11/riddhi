
import 'package:flutter/material.dart';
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
  String errorMessage = '';
  String searchQuery = '';

  final TextEditingController searchController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  // Load all products
  Future<void> loadProducts() async {
    try {
      List<Product> data = await fetchProducts();

      if (!mounted) return;

      setState(() {
        products = data;
        isLoading = false;
        errorMessage = '';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  // Search products
  Future<void> _searchProducts(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        searchQuery = '';
        isLoading = true;
        errorMessage = '';
      });

      await loadProducts();
      return;
    }

    setState(() {
      searchQuery = query.trim();
      isLoading = true;
      errorMessage = '';
    });

    try {
      List<Product> data =
          await searchProducts(searchQuery);

      if (!mounted) return;

      setState(() {
        products = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        title: const Text(
          'Product Catalogue',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [

          // Search TextField
          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(
              controller: searchController,
              onSubmitted: _searchProducts,

              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),

                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    _searchProducts('');
                  },
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),

                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),

          // Loading spinner
          if (isLoading)
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )

          // Error message
          else if (errorMessage.isNotEmpty)
            Expanded(
              child: Center(
                child: Text(errorMessage),
              ),
            )

          // Empty search result
          else if (products.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.search_off,
                      size: 70,
                      color: Colors.grey,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'No products found for "$searchQuery"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            )

          // Product List
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: products.length,

                itemBuilder: (context, index) {
                  Product product = products[index];

                  double inrPrice = product.price * 83;

                  return Card(
                    elevation: 3,
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),

                    child: Padding(
                      padding: const EdgeInsets.all(12),

                      child: Row(
                        children: [

                          // Product Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),

                            child: Image.network(
                              product.thumbnail,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,

                              errorBuilder:
                                  (context, error, stackTrace) {
                                return const SizedBox(
                                  width: 100,
                                  height: 100,
                                  child: Icon(
                                    Icons.image_not_supported,
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(width: 15),

                          // Product Details
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [
                                Text(
                                  product.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  '₹${inrPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  'Category: ${product.category}',
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  'Rating: ${product.rating}',
                                ),
                              ],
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
    );
  }
}
