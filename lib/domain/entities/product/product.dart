class Product {
  final String? id;
  final String name;
  final String? sku;
  final double price;
  final int moq;
  final int stockQuantity;
  final Map<String, dynamic>? specifications;
  final String? category;
  final List<String>? images;

  Product({
    this.id,
    required this.name,
    this.sku,
    required this.price,
    required this.moq,
    required this.stockQuantity,
    this.specifications,
    this.category,
    this.images,
  });
}
