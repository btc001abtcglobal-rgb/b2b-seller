import 'package:flutter/material.dart';

/// Temporary storage for product data during multi-step creation
class ProductFormData {
  // Basic Info
  String? name;
  String? category;
  String? description;
  String? sku;

  // Media
  List<String> imageUrls = [];

  // Pricing & MOQ
  double? price;
  int? moq;
  int? stockQuantity;
  int? lowStockThreshold;

  // Specifications
  Map<String, dynamic> specifications = {};

  // Status
  String status = 'active';

  /// Check if basic info is complete
  bool get hasBasicInfo =>
      name != null &&
      name!.isNotEmpty &&
      category != null &&
      description != null &&
      description!.isNotEmpty;

  /// Check if pricing is complete
  bool get hasPricing =>
      price != null &&
      price! > 0 &&
      moq != null &&
      moq! > 0 &&
      stockQuantity != null &&
      stockQuantity! >= 0;

  /// Check if all required data is complete
  bool get isComplete => hasBasicInfo && hasPricing;

  /// Reset all data
  void clear() {
    name = null;
    category = null;
    description = null;
    sku = null;
    imageUrls.clear();
    price = null;
    moq = null;
    stockQuantity = null;
    lowStockThreshold = null;
    specifications.clear();
    status = 'active';
  }
}

/// Provider for managing product form state across multiple screens
class ProductFormProvider extends ChangeNotifier {
  final ProductFormData _formData = ProductFormData();

  ProductFormData get formData => _formData;

  void updateBasicInfo({
    String? name,
    String? category,
    String? description,
    String? sku,
  }) {
    debugPrint('📝 UPDATE BASIC INFO:');
    if (name != null) {
      _formData.name = name;
      debugPrint('  Name: $name');
    }
    if (category != null) {
      _formData.category = category;
      debugPrint('  Category: $category');
    }
    if (description != null) {
      _formData.description = description;
      debugPrint(
        '  Description: ${description.substring(0, description.length > 50 ? 50 : description.length)}...',
      );
    }
    if (sku != null) {
      _formData.sku = sku;
      debugPrint('  SKU: $sku');
    }
    debugPrint('  ✅ Basic Info Complete: ${_formData.hasBasicInfo}');
    notifyListeners();
  }

  void updateMedia(List<String> imageUrls) {
    debugPrint('📸 UPDATE MEDIA:');
    debugPrint('  Images: ${imageUrls.length} files');
    for (int i = 0; i < imageUrls.length; i++) {
      debugPrint('  Image ${i + 1}: ${imageUrls[i]}');
    }
    _formData.imageUrls = imageUrls;
    notifyListeners();
  }

  void updatePricing({
    double? price,
    int? moq,
    int? stockQuantity,
    int? lowStockThreshold,
  }) {
    debugPrint('💰 UPDATE PRICING:');
    if (price != null) {
      _formData.price = price;
      debugPrint('  Price: ₹$price');
    }
    if (moq != null) {
      _formData.moq = moq;
      debugPrint('  MOQ: $moq');
    }
    if (stockQuantity != null) {
      _formData.stockQuantity = stockQuantity;
      debugPrint('  Stock: $stockQuantity');
    }
    if (lowStockThreshold != null) {
      _formData.lowStockThreshold = lowStockThreshold;
      debugPrint('  Low Stock Threshold: $lowStockThreshold');
    }
    debugPrint('  ✅ Pricing Complete: ${_formData.hasPricing}');
    notifyListeners();
  }

  void updateSpecifications(Map<String, dynamic> specs) {
    debugPrint('📋 UPDATE SPECIFICATIONS:');
    debugPrint('  Specs: ${specs.length} items');
    specs.forEach((key, value) {
      debugPrint('  $key: $value');
    });
    _formData.specifications = specs;
    notifyListeners();
  }

  void clearForm() {
    debugPrint('🗑️ CLEARING FORM DATA');
    _formData.clear();
    notifyListeners();
  }
}
