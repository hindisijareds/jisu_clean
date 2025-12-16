import 'package:flutter/material.dart';

import '../data/models/cart_item.dart';
import '../data/models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _itemsById = {};

  List<CartItem> get items => _itemsById.values.toList();

  int get itemsCount => _itemsById.values.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _itemsById.values.fold(0.0, (sum, item) => sum + item.lineTotal);

  bool contains(String productId) => _itemsById.containsKey(productId);

  int quantityOf(String productId) => _itemsById[productId]?.quantity ?? 0;

  void add(Product product, {int qty = 1}) {
    final existing = _itemsById[product.id];
    if (existing != null) {
      existing.quantity += qty;
    } else {
      _itemsById[product.id] = CartItem(product: product, quantity: qty);
    }
    notifyListeners();
  }

  void remove(String productId) {
    _itemsById.remove(productId);
    notifyListeners();
  }

  void setQuantity(String productId, int qty) {
    if (qty <= 0) {
      _itemsById.remove(productId);
    } else {
      final item = _itemsById[productId];
      if (item != null) item.quantity = qty;
    }
    notifyListeners();
  }

  void clear() {
    _itemsById.clear();
    notifyListeners();
  }
}
