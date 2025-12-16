import 'dart:convert';
import 'package:flutter/services.dart';

import '../../core/constants/app_constants.dart';
import '../models/product.dart';

class ProductRepository {
  Future<List<Product>> loadLocalProducts() async {
    final raw = await rootBundle.loadString(AppConstants.productsJsonPath);
    final decoded = json.decode(raw) as List<dynamic>;
    return decoded.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }
}
