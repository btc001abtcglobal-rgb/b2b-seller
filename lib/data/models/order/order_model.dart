class OrderModel {
  final String id;
  final String? orderId; // Display order number
  final String buyerId;
  final String buyerName;
  final String? buyerEmail;
  final String? buyerPhone;
  final String? buyerAddress;
  final double totalAmount;
  final double? taxAmount;
  final double? shippingAmount;
  final String
  status; // pending, confirmed, processing, shipped, delivered, cancelled
  final String? paymentStatus; // pending, paid, failed
  final String? paymentMethod;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? expectedDeliveryDate;
  final String? trackingNumber;
  final String? shippingProvider;
  final String? notes;
  final List<OrderItemModel> items;

  OrderModel({
    required this.id,
    this.orderId,
    required this.buyerId,
    required this.buyerName,
    this.buyerEmail,
    this.buyerPhone,
    this.buyerAddress,
    required this.totalAmount,
    this.taxAmount,
    this.shippingAmount,
    required this.status,
    this.paymentStatus,
    this.paymentMethod,
    required this.createdAt,
    this.updatedAt,
    this.expectedDeliveryDate,
    this.trackingNumber,
    this.shippingProvider,
    this.notes,
    required this.items,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? json['order_id'] ?? '',
      orderId: json['order_number'] ?? json['display_id'],
      buyerId: json['buyer_id'] ?? '',
      buyerName: json['buyer_name'] ?? 'Unknown Buyer',
      buyerEmail: json['buyer_email'],
      buyerPhone: json['buyer_phone'],
      buyerAddress: json['buyer_address'] ?? json['shipping_address'],
      totalAmount: (json['total_amount'] ?? 0).toDouble(),
      taxAmount: json['tax_amount'] != null
          ? (json['tax_amount'] as num).toDouble()
          : null,
      shippingAmount: json['shipping_amount'] != null
          ? (json['shipping_amount'] as num).toDouble()
          : null,
      status: json['status'] ?? 'pending',
      paymentStatus: json['payment_status'],
      paymentMethod: json['payment_method'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
      expectedDeliveryDate: json['expected_delivery_date'] != null
          ? DateTime.parse(json['expected_delivery_date'])
          : null,
      trackingNumber: json['tracking_number'],
      shippingProvider: json['shipping_provider'],
      notes: json['notes'],
      items: json['items'] != null
          ? (json['items'] as List)
                .map((i) => OrderItemModel.fromJson(i))
                .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      if (orderId != null) 'order_number': orderId,
      'buyer_id': buyerId,
      'buyer_name': buyerName,
      if (buyerEmail != null) 'buyer_email': buyerEmail,
      if (buyerPhone != null) 'buyer_phone': buyerPhone,
      if (buyerAddress != null) 'shipping_address': buyerAddress,
      'total_amount': totalAmount,
      if (taxAmount != null) 'tax_amount': taxAmount,
      if (shippingAmount != null) 'shipping_amount': shippingAmount,
      'status': status,
      if (paymentStatus != null) 'payment_status': paymentStatus,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      'created_at': createdAt.toIso8601String(),
      if (updatedAt != null) 'updated_at': updatedAt!.toIso8601String(),
      if (expectedDeliveryDate != null)
        'expected_delivery_date': expectedDeliveryDate!.toIso8601String(),
      if (trackingNumber != null) 'tracking_number': trackingNumber,
      if (shippingProvider != null) 'shipping_provider': shippingProvider,
      if (notes != null) 'notes': notes,
      'items': items.map((i) => i.toJson()).toList(),
    };
  }

  // Helper getters
  double get subtotal =>
      items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);

  bool get isPending => status == 'pending';
  bool get isConfirmed => status == 'confirmed';
  bool get isProcessing => status == 'processing';
  bool get isShipped => status == 'shipped';
  bool get isDelivered => status == 'delivered';
  bool get isCancelled => status == 'cancelled';

  bool get canConfirm => isPending;
  bool get canProcess => isConfirmed;
  bool get canShip => isProcessing;
  bool get canDeliver => isShipped;
  bool get canCancel => isPending || isConfirmed;
}

class OrderItemModel {
  final String? id;
  final String productId;
  final String productName;
  final String? productImage;
  final String? sku;
  final int quantity;
  final double price;
  final double? discount;
  final String? unit;

  OrderItemModel({
    this.id,
    required this.productId,
    required this.productName,
    this.productImage,
    this.sku,
    required this.quantity,
    required this.price,
    this.discount,
    this.unit,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'],
      productId: json['product_id'] ?? '',
      productName: json['product_name'] ?? json['name'] ?? 'Unknown Product',
      productImage: json['product_image'] ?? json['image'],
      sku: json['sku'],
      quantity: json['quantity'] ?? 0,
      price: (json['price'] ?? json['unit_price'] ?? 0).toDouble(),
      discount: json['discount'] != null
          ? (json['discount'] as num).toDouble()
          : null,
      unit: json['unit'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'product_id': productId,
      'product_name': productName,
      if (productImage != null) 'product_image': productImage,
      if (sku != null) 'sku': sku,
      'quantity': quantity,
      'price': price,
      if (discount != null) 'discount': discount,
      if (unit != null) 'unit': unit,
    };
  }

  double get total => price * quantity - (discount ?? 0);
}
