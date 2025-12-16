import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/helpers/money.dart';
import '../../providers/cart_provider.dart';
import '../widgets/qty_stepper.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.items.isEmpty
          ? Center(
              child: Text(
                'Your cart is empty.',
                style: TextStyle(color: cs.outline, fontSize: 16),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
              children: [
                ...cart.items.map((item) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              width: 70,
                              height: 70,
                              color: cs.surfaceContainerHighest.withOpacity(0.35),
                              child: Image.asset(
                                item.product.imagePaths.isNotEmpty ? item.product.imagePaths.first : '',
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) =>
                                    Center(child: Icon(Icons.image_outlined, color: cs.primary)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.product.name, maxLines: 2, overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.w800),
                                ),
                                const SizedBox(height: 4),
                                Text(Money.format(item.product.price), style: TextStyle(color: cs.primary, fontWeight: FontWeight.w800)),
                                const SizedBox(height: 8),
                                QtyStepper(
                                  value: item.quantity,
                                  onChanged: (v) => context.read<CartProvider>().setQuantity(item.product.id, v),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: 'Remove',
                            onPressed: () => context.read<CartProvider>().remove(item.product.id),
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text('Subtotal', style: TextStyle(color: cs.outline)),
                            const Spacer(),
                            Text(Money.format(cart.subtotal), style: const TextStyle(fontWeight: FontWeight.w900)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton(
                            onPressed: () => Navigator.pushNamed(context, CheckoutScreen.routeName),
                            child: const Text('Proceed to Checkout'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
