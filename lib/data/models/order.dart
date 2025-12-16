class Order {
  final String id;
  final DateTime createdAt;
  final double total;
  final int itemsCount;
  final String status;

  const Order({
    required this.id,
    required this.createdAt,
    required this.total,
    required this.itemsCount,
    required this.status,
  });
}
