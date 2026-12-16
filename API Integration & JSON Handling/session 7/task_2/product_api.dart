2.<p>Add a refresh IconButton (`Icons.refresh`) to the AppBar of `ProductListScreen` that ignores the cache, calls the API again for the current search text, updates
the cache and shows 'Updated at <time>' under the search box. Do this with a `bool forceRefresh = false` parameter on `searchProducts`. Test: search 'phone' (NETWORK),
search it again (CACHE HIT), tap refresh (NETWORK) and check the time changes. Hint: `TimeOfDay.fromDateTime(DateTime.now()).format(context)` gives a readable time.
</p>

  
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
