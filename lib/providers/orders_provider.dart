import 'dart:math';
import 'package:flutter/material.dart';

import '../data/models/order.dart';
import 'cart_provider.dart';

class OrdersProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  void seedIfEmpty() {
    if (_orders.isNotEmpty) return;
    _orders.addAll([
      Order(
        id: 'ORD-1001',
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        total: 799.00,
        itemsCount: 3,
        status: 'Delivered',
      ),
      Order(
        id: 'ORD-1002',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        total: 149.00,
        itemsCount: 1,
        status: 'Processing',
      ),
    ]);
    notifyListeners();
  }

  Order createFromCart(CartProvider cart) {
    final rand = Random();
    final id = 'ORD-${1000 + rand.nextInt(9000)}';
    final order = Order(
      id: id,
      createdAt: DateTime.now(),
      total: cart.subtotal,
      itemsCount: cart.itemsCount,
      status: 'Processing',
    );
    _orders.insert(0, order);
    notifyListeners();
    return order;
  }

  void clear() {
    _orders.clear();
    notifyListeners();
  }
}
