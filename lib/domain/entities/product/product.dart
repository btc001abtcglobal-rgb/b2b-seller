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
  final String? status;
  final String? description;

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
    this.status,
    this.description,
    this.features = const [],
    this.tags = const [],
    this.brand,
    this.manufacturer,
    this.warrantyInfo,
    this.shippingInfo,
  });

  final List<String> features;
  final List<String> tags;
  final String? brand;
  final String? manufacturer;
  final String? warrantyInfo;
  final String? shippingInfo;
}
