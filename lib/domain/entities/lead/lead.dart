class Lead {
  final String id;
  final String buyerName;
  final String requirement;
  final String? status;
  final String? priority;
  final DateTime? createdAt;

  Lead({
    required this.id,
    required this.buyerName,
    required this.requirement,
    this.status,
    this.priority,
    this.createdAt,
  });
}
