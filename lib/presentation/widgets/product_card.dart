import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/helpers/money.dart';
import '../../data/models/product.dart';
import '../../providers/cart_provider.dart';
import '../../providers/favorites_provider.dart';
import '../screens/product_details_screen.dart';
import 'rating_stars.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fav = context.watch<FavoritesProvider>().isFavorite(product.id);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, ProductDetailsScreen.routeName, arguments: product.id),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // image
            Expanded(
              child: Container(
                width: double.infinity,
                color: cs.surfaceContainerHighest.withOpacity(0.35),
                child: Stack(
                  children: [
                    Center(
                      child: Image.asset(
                        product.imagePaths.isNotEmpty ? product.imagePaths.first : '',
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) =>
                            Icon(Icons.image_outlined, size: 40, color: cs.primary),
                      ),
                    ),
                    Positioned(
                      right: 8,
                      top: 8,
                      child: IconButton.filledTonal(
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white.withOpacity(0.85),
                        ),
                        onPressed: () {
                          context.read<FavoritesProvider>().toggle(product.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(fav ? 'Removed from favorites' : 'Added to favorites'),
                              duration: const Duration(milliseconds: 850),
                            ),
                          );
                        },
                        icon: Icon(fav ? Icons.favorite_rounded : Icons.favorite_border, color: cs.primary),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.brand, style: TextStyle(color: cs.outline, fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          Money.format(product.price),
                          style: TextStyle(color: cs.primary, fontWeight: FontWeight.w900),
                        ),
                      ),
                      RatingStars(rating: product.rating, size: 14),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: FilledButton.tonalIcon(
                      onPressed: product.stock <= 0
                          ? null
                          : () {
                              context.read<CartProvider>().add(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Added to cart'), duration: Duration(milliseconds: 850)),
                              );
                            },
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Add'),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
