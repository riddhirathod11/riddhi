3.<p>Make search survive a lost connection: when `searchProducts` throws an `ApiException` and the cache holds that query, even older than 2 minutes, show the saved
products under an orange banner 'Offline: showing results saved at <time>'; otherwise show your normal error and 'Try again'. Test: search 'phone' online, turn on 
the emulator's airplane mode, tap refresh, then search 'tablet'. Submit 'catalogue_app'. Hint: If the emulator still reaches the internet, temporarily change the
host to `dummyjson.invalid`.</p>


Future<List<Product>> searchProducts(
  String query, {
  bool forceRefresh = false,
}) async {
  final normalizedQuery = query.trim().toLowerCase();

  final cachedResult = ProductCache.cache[normalizedQuery];

  if (!forceRefresh &&
      cachedResult != null &&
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

  ProductCache.cache[normalizedQuery] = CachedResult(
    products: result,
    savedAt: DateTime.now(),
  );

  return result;
}
