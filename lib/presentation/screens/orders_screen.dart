import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/helpers/money.dart';
import '../../providers/orders_provider.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final op = context.watch<OrdersProvider>();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: op.orders.isEmpty
          ? Center(child: Text('No orders yet.', style: TextStyle(color: cs.outline)))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
              itemCount: op.orders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final o = op.orders[i];
                return Card(
                  child: ListTile(
                    title: Text(o.id, style: const TextStyle(fontWeight: FontWeight.w900)),
                    subtitle: Text(
                      '${o.status} • ${o.itemsCount} item(s) • ${o.createdAt.toLocal().toString().split(".").first}',
                      style: TextStyle(color: cs.outline),
                    ),
                    trailing: Text(Money.format(o.total), style: TextStyle(color: cs.primary, fontWeight: FontWeight.w900)),
                  ),
                );
              },
            ),
    );
  }
}
