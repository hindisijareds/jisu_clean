class Product {
  final String id;
  final String name;
  final String category;
  final String brand;
  final double price;
  final double rating;
  final int stock;
  final String description;
  final List<String> imagePaths;
  final bool isFeatured;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.brand,
    required this.price,
    required this.rating,
    required this.stock,
    required this.description,
    required this.imagePaths,
    required this.isFeatured,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
      brand: (json['brand'] ?? '').toString(),
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: (json['stock'] as num).toInt(),
      description: (json['description'] ?? '').toString(),
      imagePaths: List<String>.from(json['imagePaths'] ?? const []),
      isFeatured: (json['isFeatured'] ?? false) as bool,
    );
  }
}
