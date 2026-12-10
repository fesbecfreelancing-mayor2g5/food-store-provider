import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  // Private list: only this class can change it.
  final List<Product> _items = [];

  // ---------- GETTERS (read-only values) ----------
  UnmodifiableListView<Product> get items => UnmodifiableListView(_items);

  int get itemCount => _items.length;

  double get totalPrice =>
      _items.fold<double>(0, (sum, item) => sum + item.price);

  bool get isEmpty => _items.isEmpty;

  // ---------- ACTIONS ----------
  void addItem(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
