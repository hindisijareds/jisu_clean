import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/helpers/money.dart';
import '../../providers/cart_provider.dart';
import '../../providers/orders_provider.dart';

class CheckoutScreen extends StatelessWidget {
  static const routeName = '/checkout';
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: cart.items.isEmpty
          ? Center(child: Text('Cart is empty.', style: TextStyle(color: cs.outline)))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Delivery Details', style: TextStyle(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 10),
                        Text('Name: Jisu Customer', style: TextStyle(color: cs.outline)),
                        Text('Address: (Mock) Cebu, Philippines', style: TextStyle(color: cs.outline)),
                        Text('Contact: 09xx-xxx-xxxx', style: TextStyle(color: cs.outline)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Order Summary', style: TextStyle(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 10),
                        ...cart.items.map((e) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Expanded(child: Text('${e.product.name} x${e.quantity}', maxLines: 1, overflow: TextOverflow.ellipsis)),
                              Text(Money.format(e.lineTotal)),
                            ],
                          ),
                        )),
                        const Divider(height: 18),
                        Row(
                          children: [
                            Text('Total', style: TextStyle(color: cs.outline)),
                            const Spacer(),
                            Text(Money.format(cart.subtotal),
                                style: TextStyle(fontWeight: FontWeight.w900, color: cs.primary, fontSize: 16)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                SizedBox(
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: () {
                      final order = context.read<OrdersProvider>().createFromCart(cart);
                      context.read<CartProvider>().clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Order placed: ${order.id}'), duration: const Duration(milliseconds: 1200)),
                      );
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.verified_rounded),
                    label: const Text('Place Order (Mock)'),
                  ),
                ),
              ],
            ),
    );
  }
}
