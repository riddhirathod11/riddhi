1.<p>Create a Flutter project named 'fest_cart' for a fictional fest pass shop. Add the `provider` package (`flutter pub add provider`).
Create `lib/models/fest_pass.dart` (name, price) and `lib/providers/cart_provider.dart` with `CartProvider extends ChangeNotifier`, 
an `items` getter and an `add` method that calls `notifyListeners()`. Wrap the app in `ChangeNotifierProvider` and show 'Passes in 
cart: 0' on HomeScreen using `context.watch<CartProvider>()`.</p>

  
class FestPass {
  final String name;
  final double price;

  FestPass({
    required this.name,
    required this.price,
  });
}


