import 'package:flutter/material.dart';

import '../data/models/product.dart';
import '../data/repositories/product_repository.dart';
import '../core/constants/app_constants.dart';

class ProductsProvider extends ChangeNotifier {
  final _repo = ProductRepository();

  List<Product> _all = [];
  bool _loading = false;
  String _query = '';
  String _category = AppConstants.categoriesAll;

  List<Product> get all => _all;
  bool get loading => _loading;

  String get query => _query;
  String get category => _category;

  List<String> get categories {
    final set = <String>{AppConstants.categoriesAll};
    for (final p in _all) {
      set.add(p.category);
    }
    return set.toList();
  }

  List<Product> get featured => _all.where((p) => p.isFeatured).toList();

  List<Product> get filtered {
    final q = _query.trim().toLowerCase();
    return _all.where((p) {
      final matchesCategory = _category == AppConstants.categoriesAll || p.category == _category;
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  Product? byId(String id) {
    try {
      return _all.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> loadProducts() async {
    _loading = true;
    notifyListeners();
    try {
      _all = await _repo.loadLocalProducts();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setCategory(String value) {
    _category = value;
    notifyListeners();
  }

  void resetFilters() {
    _query = '';
    _category = AppConstants.categoriesAll;
    notifyListeners();
  }
}
