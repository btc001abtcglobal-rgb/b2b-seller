class LeadModel {
  final String id;
  final String buyerName;
  final String requirement;
  final String? status;
  final String? priority;
  final DateTime? createdAt;
  final String? buyerEmail;
  final String? buyerPhone;
  final String? buyerCompany;
  final String? source;
  final Map<String, dynamic>? requirements;
  final bool? isBlocked;
  final bool? isReported;
  final DateTime? lastContactedAt;
  final double? conversionValue;

  LeadModel({
    required this.id,
    required this.buyerName,
    required this.requirement,
    this.status,
    this.priority,
    this.createdAt,
    this.buyerEmail,
    this.buyerPhone,
    this.buyerCompany,
    this.source,
    this.requirements,
    this.isBlocked,
    this.isReported,
    this.lastContactedAt,
    this.conversionValue,
  });

  factory LeadModel.fromJson(Map<String, dynamic> json) {
    return LeadModel(
      id: json['id'] ?? json['lead_id'] ?? '',
      buyerName: json['buyer_name'] ?? json['buyer'] ?? '',
      buyerEmail: json['buyer_email'],
      buyerPhone: json['buyer_phone'],
      buyerCompany: json['buyer_company'],
      requirement: _parseRequirement(json),
      status: json['status'],
      priority: json['priority'],
      source: json['source'],
      requirements: json['requirements'] is Map
          ? json['requirements'] as Map<String, dynamic>
          : null,
      isBlocked: json['is_blocked'],
      isReported: json['is_reported'],
      conversionValue: (json['conversion_value'] as num?)?.toDouble(),
      lastContactedAt: json['last_contacted_at'] != null
          ? DateTime.tryParse(json['last_contacted_at'])
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
    );
  }

  static String _parseRequirement(Map<String, dynamic> json) {
    if (json['requirement'] != null) return json['requirement'].toString();
    if (json['requirements'] != null && json['requirements'] is Map) {
      final reqs = json['requirements'] as Map;
      return reqs['product_category'] ??
          reqs['category'] ??
          reqs['details'] ??
          'Enquiry';
    }
    return 'Enquiry';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'buyer_name': buyerName,
      'buyer_email': buyerEmail,
      'buyer_phone': buyerPhone,
      'buyer_company': buyerCompany,
      'requirement': requirement,
      'status': status,
      'priority': priority,
      'source': source,
      'requirements': requirements,
      'is_blocked': isBlocked,
      'is_reported': isReported,
      'conversion_value': conversionValue,
      'last_contacted_at': lastContactedAt?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
