class LeadModel {
  final String id;
  final String buyerName;
  final String requirement;
  final String? status;
  final String? priority;
  final DateTime? createdAt;

  LeadModel({
    required this.id,
    required this.buyerName,
    required this.requirement,
    this.status,
    this.priority,
    this.createdAt,
  });

  factory LeadModel.fromJson(Map<String, dynamic> json) {
    return LeadModel(
      id: json['id'] ?? json['lead_id'] ?? '',
      buyerName: json['buyer_name'] ?? json['buyer'] ?? '',
      requirement: json['requirement'] ?? '',
      status: json['status'],
      priority: json['priority'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'buyer_name': buyerName,
      'requirement': requirement,
      'status': status,
      'priority': priority,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
