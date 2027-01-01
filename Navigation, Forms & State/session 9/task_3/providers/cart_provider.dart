3.<p>Add a CartScreen to 'fest_cart', opened by a 'View Cart' button on CatalogueScreen. Use `Consumer<CartProvider>` to show each pass as a Row with name, price and a 
'Remove' button, plus 'Total: ₹X' and 'Cart is empty' when nothing is added. Add `remove` and a `total` getter to CartProvider. Hint: `for (final p in cart.items) 
Row(...)` works inside `children`. Constraint: Do not pass the cart through a constructor or arguments.</p>

  
import 'package:flutter/material.dart';
import '../models/fest_pass.dart';

class CartProvider extends ChangeNotifier {
  final List<FestPass> _items = [];

  List<FestPass> get items => List.unmodifiable(_items);

  // Calculate total price
  double get total {
    return _items.fold(
      0,
      (sum, pass) => sum + pass.price,
    );
  }

  // Add pass
  void add(FestPass pass) {
    _items.add(pass);
    notifyListeners();
  }

  // Remove pass
  void remove(FestPass pass) {
    _items.remove(pass);
    notifyListeners();
  }
}


