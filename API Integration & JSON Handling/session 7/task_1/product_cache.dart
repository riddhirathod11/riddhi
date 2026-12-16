1.<p>Create 'lib/product_cache.dart' in 'catalogue_app' with a class `ProductCache` holding a `static final Map<String, CachedResult>` keyed by the lowercase query, 
where `CachedResult` stores a `List<Product>` and a `DateTime savedAt`. Change `searchProducts` to return a result saved under 2 minutes ago without any API call,
printing 'CACHE HIT: phone' or 'NETWORK: phone'. Test the order phone, laptop, phone: the console must show NETWORK, NETWORK, CACHE HIT. Hint: `DateTime.now().
difference(savedAt) < const Duration(minutes: 2)` tests freshness.</p>


  
import 'product.dart';

class CachedResult {
  final List<Product> products;
  final DateTime savedAt;

  CachedResult({
    required this.products,
    required this.savedAt,
  });
}

class ProductCache {
  static final Map<String, CachedResult> cache = {};
}



