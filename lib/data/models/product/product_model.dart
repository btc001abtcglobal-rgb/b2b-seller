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
  final String? status;
  final String? description;
  final List<String>? features;
  final String? brand;
  final String? manufacturer;
  final String? warrantyInfo;
  final String? shippingInfo;
  final List<String>? tags;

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
    this.status,
    this.description,
    this.features,
    this.brand,
    this.manufacturer,
    this.warrantyInfo,
    this.shippingInfo,
    this.tags,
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
      status:
          json['status'] ?? (json['is_active'] == true ? 'active' : 'inactive'),
      description: json['description'],
      features: json['features'] != null
          ? List<String>.from(json['features'])
          : null,
      brand: json['brand'],
      manufacturer: json['manufacturer'],
      warrantyInfo: json['warranty_info'],
      shippingInfo: json['shipping_info'],
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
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
      if (status != null) 'status': status,
      if (description != null) 'description': description,
      if (features != null) 'features': features,
      if (brand != null) 'brand': brand,
      if (manufacturer != null) 'manufacturer': manufacturer,
      if (warrantyInfo != null) 'warranty_info': warrantyInfo,
      if (shippingInfo != null) 'shipping_info': shippingInfo,
      if (tags != null) 'tags': tags,
    };
  }
}
