class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class RegisterRequest {
  final String email;
  final String password;
  final String otp;
  final String businessName;
  final String businessType;
  final LocationRequest location;
  final CategoriesRequest categories;

  RegisterRequest({
    required this.email,
    required this.password,
    required this.otp,
    required this.businessName,
    required this.businessType,
    required this.location,
    required this.categories,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'password': password,
    'otp': otp,
    'business_name': businessName,
    'business_type': businessType,
    'location': location.toJson(),
    'categories': categories.toJson(),
  };
}

class LocationRequest {
  final String country;
  final String state;
  final String city;
  final String pincode;
  final String address;

  LocationRequest({
    required this.country,
    required this.state,
    required this.city,
    required this.pincode,
    required this.address,
  });

  Map<String, dynamic> toJson() => {
    'country': country,
    'state': state,
    'city': city,
    'pincode': pincode,
    'address': address,
  };
}

class CategoriesRequest {
  final String primary;
  final List<String> secondary;

  CategoriesRequest({required this.primary, this.secondary = const []});

  Map<String, dynamic> toJson() => {'primary': primary, 'secondary': secondary};
}

class OtpRequest {
  final String email;

  OtpRequest({required this.email});

  Map<String, dynamic> toJson() => {'email': email};
}

class LogoutRequest {
  final String refreshToken;

  LogoutRequest({required this.refreshToken});

  Map<String, dynamic> toJson() => {'refresh_token': refreshToken};
}

class RefreshTokenRequest {
  final String refreshToken;

  RefreshTokenRequest({required this.refreshToken});

  Map<String, dynamic> toJson() => {'refresh_token': refreshToken};
}
