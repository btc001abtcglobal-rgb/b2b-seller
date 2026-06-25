class BusinessEntity {
  final String id;
  final String name;
  final String? slug;
  final String? industry;
  final String? companyAddress;
  final String? logoUrl;
  final String? bannerUrl;
  final String? businessDescription;
  final String? phone;
  final String? email;
  final String? website;
  final List<CertificationEntity>? certifications;
  final Map<String, dynamic>? workingHours;
  final Map<String, dynamic>? socialMedia;
  final String? taxId;
  final bool? isActive;
  final String? planTier;
  final int? profileCompletionPercentage;

  BusinessEntity({
    required this.id,
    required this.name,
    this.slug,
    this.industry,
    this.companyAddress,
    this.logoUrl,
    this.bannerUrl,
    this.businessDescription,
    this.phone,
    this.email,
    this.website,
    this.certifications,
    this.workingHours,
    this.socialMedia,
    this.taxId,
    this.isActive,
    this.planTier,
    this.profileCompletionPercentage,
  });
}

class CertificationEntity {
  final String name;
  final String? issuingAuthority;
  final String? certificateUrl;
  final String? issuedDate;
  final String? expiryDate;

  CertificationEntity({
    required this.name,
    this.issuingAuthority,
    this.certificateUrl,
    this.issuedDate,
    this.expiryDate,
  });
}
