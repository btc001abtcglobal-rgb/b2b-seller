class ProductModel {
  final String? id;
  final String name;
  final String? sku;
  final double price;
  final int moq;
  final int stockQuantity;
  final Map<String, dynamic>? specifications;
  final String? category;
  final List<String>? images;

  ProductModel({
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

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'] ?? '',
      sku: json['sku'],
      price: (json['price'] ?? 0).toDouble(),
      moq: json['moq'] ?? 1,
      stockQuantity: json['stock_quantity'] ?? 0,
      specifications: json['specifications'],
      category: json['category'],
      images: json['images'] != null ? List<String>.from(json['images']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (sku != null) 'sku': sku,
      'price': price,
      'moq': moq,
      'stock_quantity': stockQuantity,
      if (specifications != null) 'specifications': specifications,
      if (category != null) 'category': category,
      if (images != null) 'images': images,
    };
  }
}
