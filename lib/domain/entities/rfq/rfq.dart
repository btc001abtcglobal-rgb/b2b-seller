class Rfq {
  final String id;
  final String buyerId;
  final String title;
  final String description;
  final String category;
  final int quantity;
  final String unit;
  final double targetPrice;
  final String deliveryLocation;
  final DateTime? deliveryTimeline;
  final String status;
  final DateTime? expiresAt;
  final DateTime? createdAt;
  final int quoteCount;

  Rfq({
    required this.id,
    required this.buyerId,
    required this.title,
    required this.description,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.targetPrice,
    required this.deliveryLocation,
    this.deliveryTimeline,
    required this.status,
    this.expiresAt,
    this.createdAt,
    this.quoteCount = 0,
  });
}

class Quote {
  final String? id;
  final String rfqId;
  final String? sellerTenantId;
  final double pricePerUnit;
  final double? totalPrice;
  final String currency;
  final DateTime? validityDate;
  final String? termsAndConditions;
  final String? status;
  final String? sellerName;
  final DateTime? createdAt;

  Quote({
    this.id,
    required this.rfqId,
    this.sellerTenantId,
    required this.pricePerUnit,
    this.totalPrice,
    required this.currency,
    this.validityDate,
    this.termsAndConditions,
    this.status,
    this.sellerName,
    this.createdAt,
  });
}
