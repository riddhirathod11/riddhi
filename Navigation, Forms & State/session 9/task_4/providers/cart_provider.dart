
import 'package:flutter/material.dart';
import '../models/fest_pass.dart';

class CartProvider extends ChangeNotifier {
  final List<FestPass> _items = [];

  List<FestPass> get items => List.unmodifiable(_items);

  double get total {
    return _items.fold(
      0,
      (sum, pass) => sum + pass.price,
    );
  }

  void add(FestPass pass) {
    // Prevent adding the same pass twice.
    if (_items.contains(pass)) {
      return;
    }

    _items.add(pass);
    notifyListeners();
  }

  void remove(FestPass pass) {
    _items.remove(pass);
    notifyListeners();
  }
}
