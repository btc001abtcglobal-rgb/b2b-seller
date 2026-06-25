class VerificationStatusModel {
  final String status; // 'pending', 'verified', 'rejected', 'not_started'
  final String? rejectionReason;
  final List<VerificationDocModel> documents;

  VerificationStatusModel({
    required this.status,
    this.rejectionReason,
    required this.documents,
  });

  factory VerificationStatusModel.fromJson(Map<String, dynamic> json) {
    return VerificationStatusModel(
      status: json['status'] ?? 'not_started',
      rejectionReason: json['rejection_reason'],
      documents: (json['documents'] as List? ?? [])
          .map((doc) => VerificationDocModel.fromJson(doc))
          .toList(),
    );
  }
}

class VerificationDocModel {
  final String id;
  final String type; // 'GSTIN', 'PAN', 'Business License', etc.
  final String status; // 'pending', 'verified', 'rejected'
  final String? fileUrl;
  final String? rejectionReason;

  VerificationDocModel({
    required this.id,
    required this.type,
    required this.status,
    this.fileUrl,
    this.rejectionReason,
  });

  factory VerificationDocModel.fromJson(Map<String, dynamic> json) {
    return VerificationDocModel(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      status: json['status'] ?? 'pending',
      fileUrl: json['file_url'],
      rejectionReason: json['rejection_reason'],
    );
  }
}
