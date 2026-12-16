
Future<List<Product>> searchProducts(String query) async {
  final normalizedQuery = query.trim().toLowerCase();

  // Check cache first
  final cachedResult = ProductCache.cache[normalizedQuery];

  if (cachedResult != null &&
      DateTime.now().difference(cachedResult.savedAt) <
          const Duration(minutes: 2)) {
    print('CACHE HIT: $normalizedQuery');

    return cachedResult.products;
  }

  print('NETWORK: $normalizedQuery');

  final uri = Uri.https(
    'dummyjson.com',
    '/products/search',
    {'q': query},
  );

  final response = await getChecked(uri);

  final data = jsonDecode(response.body);

  final List products = data['products'];

  final result = products.map((item) {
    return Product.fromJson(item);
  }).toList();

  // Save result in cache
  ProductCache.cache[normalizedQuery] = CachedResult(
    products: result,
    savedAt: DateTime.now(),
  );

  return result;
}
