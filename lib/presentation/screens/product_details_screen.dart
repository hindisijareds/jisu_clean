import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/helpers/money.dart';
import '../../providers/cart_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/products_provider.dart';
import '../widgets/rating_stars.dart';

class ProductDetailsScreen extends StatefulWidget {
  static const routeName = '/product';
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final _pageController = PageController();
  int _imgIndex = 0;

  @override
  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)?.settings.arguments as String?;
    final product = id == null ? null : context.watch<ProductsProvider>().byId(id);

    if (product == null) {
      return const Scaffold(
        body: Center(child: Text('Product not found')),
      );
    }

    final fav = context.watch<FavoritesProvider>().isFavorite(product.id);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          IconButton(
            tooltip: 'Favorite',
            onPressed: () {
              context.read<FavoritesProvider>().toggle(product.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(fav ? 'Removed from favorites' : 'Added to favorites'),
                  duration: const Duration(milliseconds: 900),
                ),
              );
            },
            icon: Icon(fav ? Icons.favorite_rounded : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 260,
              color: cs.surfaceContainerHighest.withOpacity(0.35),
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: product.imagePaths.length,
                    onPageChanged: (i) => setState(() => _imgIndex = i),
                    itemBuilder: (_, i) => Image.asset(
                      product.imagePaths[i],
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          Center(child: Icon(Icons.image_outlined, size: 44, color: cs.primary)),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 10,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(product.imagePaths.length, (i) {
                        final active = i == _imgIndex;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 8,
                          width: active ? 22 : 8,
                          decoration: BoxDecoration(
                            color: active ? cs.primary : cs.outlineVariant,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        );
                      }),
                    ),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          Text(product.brand, style: TextStyle(color: cs.outline, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(product.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),

          Row(
            children: [
              RatingStars(rating: product.rating),
              const SizedBox(width: 8),
              Text(product.rating.toStringAsFixed(1), style: TextStyle(color: cs.outline)),
              const Spacer(),
              Text(
                Money.format(product.price),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: cs.primary),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Text(product.description, style: TextStyle(color: cs.onSurface.withOpacity(0.78))),
          const SizedBox(height: 14),

          Row(
            children: [
              Icon(Icons.inventory_2_outlined, color: cs.outline),
              const SizedBox(width: 8),
              Text('Stock: ${product.stock}', style: TextStyle(color: cs.outline)),
            ],
          ),

          const SizedBox(height: 18),
          SizedBox(
            height: 52,
            child: FilledButton.icon(
              onPressed: product.stock <= 0
                  ? null
                  : () {
                      context.read<CartProvider>().add(product, qty: 1);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Added to cart'), duration: Duration(milliseconds: 900)),
                      );
                    },
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: const Text('Add to Cart'),
            ),
          ),
        ],
      ),
    );
  }
}
