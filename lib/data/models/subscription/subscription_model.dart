class SubscriptionPlanModel {
  final String id;
  final String name;
  final double price;
  final String interval;
  final List<String> features;

  SubscriptionPlanModel({
    required this.id,
    required this.name,
    required this.price,
    required this.interval,
    required this.features,
  });

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlanModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      interval: json['interval'] ?? 'month',
      features: List<String>.from(json['features'] ?? []),
    );
  }
}

class UserSubscriptionModel {
  final String planName;
  final DateTime expiryDate;
  final bool autoRenew;

  UserSubscriptionModel({
    required this.planName,
    required this.expiryDate,
    required this.autoRenew,
  });

  factory UserSubscriptionModel.fromJson(Map<String, dynamic> json) {
    return UserSubscriptionModel(
      planName: json['plan_name'] ?? '',
      expiryDate: json['expiry_date'] != null
          ? DateTime.parse(json['expiry_date'])
          : DateTime.now(),
      autoRenew: json['auto_renew'] ?? false,
    );
  }
}

class InvoiceModel {
  final String id;
  final double amount;
  final String status;
  final DateTime date;
  final String? downloadUrl;

  InvoiceModel({
    required this.id,
    required this.amount,
    required this.status,
    required this.date,
    this.downloadUrl,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      id: json['id'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      status: json['status'] ?? '',
      date: json['date'] != null
          ? DateTime.parse(json['date'])
          : DateTime.now(),
      downloadUrl: json['download_url'],
    );
  }
}
