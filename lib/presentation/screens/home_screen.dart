import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/products_provider.dart';
import '../widgets/app_search_bar.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';
import 'product_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pp = context.watch<ProductsProvider>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/images/logo.png', height: 28, errorBuilder: (_, __, ___) {
              return const Icon(Icons.cleaning_services_rounded);
            }),
            const SizedBox(width: 10),
            const Text('Jisu Clean'),
          ],
        ),
      ),
      body: pp.loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => context.read<ProductsProvider>().loadProducts(),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
                children: [
                  AppSearchBar(
                    hint: 'Search mops, wipes, brands...',
                    value: pp.query,
                    onChanged: (v) => context.read<ProductsProvider>().setQuery(v),
                    onClear: () => context.read<ProductsProvider>().setQuery(''),
                  ),
                  const SizedBox(height: 14),

                  // categories
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Categories', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      TextButton(
                        onPressed: () => context.read<ProductsProvider>().resetFilters(),
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 44,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: pp.categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (_, i) {
                        final c = pp.categories[i];
                        return CategoryChip(
                          label: c,
                          selected: c == pp.category,
                          onTap: () {
                            context.read<ProductsProvider>().setCategory(c);
                            Navigator.pushNamed(context, ProductListScreen.routeName, arguments: c);
                          },
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 18),
                  Text('Featured', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: pp.featured.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (_, i) => ProductCard(product: pp.featured[i]),
                  ),

                  const SizedBox(height: 18),
                  Text('All Products', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: pp.filtered.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (_, i) => ProductCard(product: pp.filtered[i]),
                  ),
                ],
              ),
            ),
    );
  }
}
