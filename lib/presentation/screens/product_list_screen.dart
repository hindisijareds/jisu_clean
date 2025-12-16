import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/products_provider.dart';
import '../widgets/app_search_bar.dart';
import '../widgets/product_card.dart';

class ProductListScreen extends StatelessWidget {
  static const routeName = '/products';
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categoryArg = ModalRoute.of(context)?.settings.arguments;
    final category = (categoryArg is String && categoryArg.isNotEmpty)
        ? categoryArg
        : context.watch<ProductsProvider>().category;

    final pp = context.watch<ProductsProvider>();
    final items = pp.all.where((p) {
      if (category == AppConstants.categoriesAll) return true;
      return p.category == category;
    }).where((p) {
      final q = pp.query.trim().toLowerCase();
      if (q.isEmpty) return true;
      return p.name.toLowerCase().contains(q) ||
          p.brand.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category == AppConstants.categoriesAll ? 'Products' : category)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
        children: [
          AppSearchBar(
            hint: 'Search in $category...',
            value: pp.query,
            onChanged: (v) => context.read<ProductsProvider>().setQuery(v),
            onClear: () => context.read<ProductsProvider>().setQuery(''),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (_, i) => ProductCard(product: items[i]),
          ),
        ],
      ),
    );
  }
}
