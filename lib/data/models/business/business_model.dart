import '../../../domain/entities/business_entity.dart';

class BusinessModel extends BusinessEntity {
  BusinessModel({
    required super.id,
    required super.name,
    super.slug,
    super.industry,
    super.companyAddress,
    super.logoUrl,
    super.bannerUrl,
    super.businessDescription,
    super.phone,
    super.email,
    super.website,
    super.certifications,
    super.workingHours,
    super.socialMedia,
    super.taxId,
    super.isActive,
    super.planTier,
    super.profileCompletionPercentage,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      id: json['id'] ?? json['seller_id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'],
      industry: json['industry'],
      companyAddress: json['company_address'],
      logoUrl: json['logo_url'],
      bannerUrl: json['banner_url'],
      businessDescription: json['business_description'],
      phone: json['phone'],
      email: json['email'],
      website: json['website'],
      certifications: json['certifications'] != null
          ? (json['certifications'] as List)
                .map((c) => CertificationModel.fromJson(c))
                .toList()
          : null,
      workingHours: json['working_hours'],
      socialMedia: json['social_media'],
      taxId: json['tax_id'],
      isActive: json['is_active'],
      planTier: json['plan_tier'],
      profileCompletionPercentage: json['profile_completion_percentage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'industry': industry,
      'company_address': companyAddress,
      'logo_url': logoUrl,
      'banner_url': bannerUrl,
      'business_description': businessDescription,
      'phone': phone,
      'email': email,
      'website': website,
      'certifications': certifications
          ?.map((c) => (c as CertificationModel).toJson())
          .toList(),
      'working_hours': workingHours,
      'social_media': socialMedia,
      'tax_id': taxId,
      'is_active': isActive,
      'plan_tier': planTier,
      'profile_completion_percentage': profileCompletionPercentage,
    };
  }
}

class CertificationModel extends CertificationEntity {
  CertificationModel({
    required super.name,
    super.issuingAuthority,
    super.certificateUrl,
    super.issuedDate,
    super.expiryDate,
  });

  factory CertificationModel.fromJson(Map<String, dynamic> json) {
    return CertificationModel(
      name: json['name'] ?? '',
      issuingAuthority: json['issuing_authority'],
      certificateUrl: json['certificate_url'],
      issuedDate: json['issued_date'],
      expiryDate: json['expiry_date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'issuing_authority': issuingAuthority,
      'certificate_url': certificateUrl,
      'issued_date': issuedDate,
      'expiry_date': expiryDate,
    };
  }
}
