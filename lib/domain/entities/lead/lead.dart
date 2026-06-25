class Lead {
  final String id;
  final String buyerName;
  final String requirement;
  final String? status;
  final String? priority;
  final String? buyerEmail;
  final String? buyerPhone;
  final String? buyerCompany;
  final String? source;
  final Map<String, dynamic>? requirements;
  final bool? isBlocked;
  final bool? isReported;
  final DateTime? lastContactedAt;
  final double? conversionValue;
  final DateTime? createdAt;

  Lead({
    required this.id,
    required this.buyerName,
    required this.requirement,
    this.status,
    this.priority,
    this.buyerEmail,
    this.buyerPhone,
    this.buyerCompany,
    this.source,
    this.requirements,
    this.isBlocked,
    this.isReported,
    this.lastContactedAt,
    this.conversionValue,
    this.createdAt,
  });
}
