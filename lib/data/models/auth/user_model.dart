import '/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required super.userId,
    required super.email,
    required super.role,
    super.business,
    super.token,
    super.refreshToken,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId:
          json['user_id'] ??
          json['seller_id'] ??
          '', // Handle various ID fields
      email: json['email'] ?? '',
      role: json['role'] ?? '',
      business: json['business'] != null
          ? BusinessModel.fromJson(json['business'])
          : null,
      token: json['access_token'] ?? json['token'], // Map access_token to token
      refreshToken: json['refresh_token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'email': email,
      'role': role,
      'business': (business as BusinessModel?)?.toJson(),
      'token': token,
      'refresh_token': refreshToken,
    };
  }
}

class BusinessModel extends BusinessEntity {
  BusinessModel({
    required super.businessId,
    required super.businessName,
    required super.businessType,
    required super.verificationStatus,
    super.location,
    super.categories,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      businessId: json['business_id'] ?? '',
      businessName: json['business_name'] ?? '',
      businessType: json['business_type'] ?? '',
      verificationStatus: json['verification_status'] ?? 'pending',
      location: json['location'] != null
          ? LocationModel.fromJson(json['location'])
          : null,
      categories: json['categories'] != null
          ? CategoriesModel.fromJson(json['categories'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'business_id': businessId,
      'business_name': businessName,
      'business_type': businessType,
      'verification_status': verificationStatus,
      'location': (location as LocationModel?)?.toJson(),
      'categories': (categories as CategoriesModel?)?.toJson(),
    };
  }
}

class LocationModel extends LocationEntity {
  LocationModel({
    required super.country,
    required super.state,
    required super.city,
    required super.pincode,
    required super.address,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      country: json['country'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      pincode: json['pincode'] ?? '',
      address: json['address'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'state': state,
      'city': city,
      'pincode': pincode,
      'address': address,
    };
  }
}

class CategoriesModel extends CategoriesEntity {
  CategoriesModel({required super.primary, required super.secondary});

  factory CategoriesModel.fromJson(Map<String, dynamic> json) {
    return CategoriesModel(
      primary: json['primary'] ?? '',
      secondary: List<String>.from(json['secondary'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {'primary': primary, 'secondary': secondary};
  }
}
