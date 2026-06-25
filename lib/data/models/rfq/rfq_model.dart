import 'package:b2b_seller/domain/entities/rfq/rfq.dart';

class RfqModel extends Rfq {
  RfqModel({
    required super.id,
    required super.buyerId,
    required super.title,
    required super.description,
    required super.category,
    required super.quantity,
    required super.unit,
    required super.targetPrice,
    required super.deliveryLocation,
    super.deliveryTimeline,
    required super.status,
    super.expiresAt,
    super.createdAt,
    super.quoteCount,
  });

  factory RfqModel.fromJson(Map<String, dynamic> json) {
    return RfqModel(
      id: json['id'] ?? '',
      buyerId: json['buyer_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      quantity: json['quantity'] ?? 0,
      unit: json['unit'] ?? '',
      targetPrice: (json['target_price'] ?? 0).toDouble(),
      deliveryLocation: json['delivery_location'] ?? '',
      deliveryTimeline: json['delivery_timeline'] != null
          ? DateTime.parse(json['delivery_timeline'])
          : null,
      status: json['status'] ?? '',
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      quoteCount: json['quote_count'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'buyer_id': buyerId,
      'title': title,
      'description': description,
      'category': category,
      'quantity': quantity,
      'unit': unit,
      'target_price': targetPrice,
      'delivery_location': deliveryLocation,
      'delivery_timeline': deliveryTimeline?.toIso8601String(),
      'status': status,
      'expires_at': expiresAt?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
      'quote_count': quoteCount,
    };
  }
}

class QuoteModel extends Quote {
  QuoteModel({
    super.id,
    required super.rfqId,
    super.sellerTenantId,
    required super.pricePerUnit,
    super.totalPrice,
    required super.currency,
    super.validityDate,
    super.termsAndConditions,
    super.status,
    super.sellerName,
    super.createdAt,
  });

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      id: json['id'],
      rfqId: json['rfq_id'] ?? '',
      sellerTenantId: json['seller_tenant_id'],
      pricePerUnit: (json['price_per_unit'] ?? 0).toDouble(),
      totalPrice: (json['total_price'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'INR',
      validityDate: json['validity_date'] != null
          ? DateTime.parse(json['validity_date'])
          : null,
      termsAndConditions: json['terms_and_conditions'],
      status: json['status'],
      sellerName: json['seller_name'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'rfq_id': rfqId,
      if (sellerTenantId != null) 'seller_tenant_id': sellerTenantId,
      'price_per_unit': pricePerUnit,
      if (totalPrice != null) 'total_price': totalPrice,
      'currency': currency,
      if (validityDate != null)
        'validity_date': validityDate?.toIso8601String(),
      if (termsAndConditions != null)
        'terms_and_conditions': termsAndConditions,
      if (status != null) 'status': status,
      if (sellerName != null) 'seller_name': sellerName,
      if (createdAt != null) 'created_at': createdAt?.toIso8601String(),
    };
  }
}
