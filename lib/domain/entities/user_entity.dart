class UserEntity {
  final String userId;
  final String email;
  final String role;
  final BusinessEntity? business;
  final String? token; // Assuming token might be here or separate
  final String? refreshToken;

  UserEntity({
    required this.userId,
    required this.email,
    required this.role,
    this.business,
    this.token,
    this.refreshToken,
  });
}

class BusinessEntity {
  final String businessId;
  final String businessName;
  final String businessType;
  final String verificationStatus;
  final LocationEntity? location;
  final CategoriesEntity? categories;

  BusinessEntity({
    required this.businessId,
    required this.businessName,
    required this.businessType,
    required this.verificationStatus,
    this.location,
    this.categories,
  });
}

class LocationEntity {
  final String country;
  final String state;
  final String city;
  final String pincode;
  final String address;

  LocationEntity({
    required this.country,
    required this.state,
    required this.city,
    required this.pincode,
    required this.address,
  });
}

class CategoriesEntity {
  final String primary;
  final List<String> secondary;

  CategoriesEntity({required this.primary, required this.secondary});
}
