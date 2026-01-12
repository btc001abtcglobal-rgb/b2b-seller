import 'package:dio/dio.dart';
import '/core/errors/exceptions.dart';
import '/core/network/api_config.dart';
import '/core/network/dio_client.dart';
import '/data/models/auth/auth_request_models.dart';
import '/data/models/auth/forgot_password_models.dart';
import '/data/models/auth/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(LoginRequest request);
  Future<UserModel> register(RegisterRequest request);
  Future<void> requestOtp(OtpRequest request);
  Future<void> forgotPassword(ForgotPasswordRequest request);
  Future<UserModel> verifyOtp(VerifyOtpRequest request);
  Future<void> resetPassword(ResetPasswordRequest request);
  Future<void> logout(LogoutRequest request);
  Future<UserModel> refreshToken(RefreshTokenRequest request);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<UserModel> login(LoginRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.login,
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          data['email'] = request.email;
          data['role'] = data['role'] ?? 'seller';
        }
        return UserModel.fromJson(data);
      } else {
        throw ServerException(message: 'Login failed');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Login failed'));
    }
  }

  @override
  Future<UserModel> register(RegisterRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.register,
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        Map<String, dynamic> userData = {};
        if (data is Map<String, dynamic>) {
          if (data.containsKey('data')) {
            userData = Map<String, dynamic>.from(data['data']);
          } else {
            userData = Map<String, dynamic>.from(data);
          }
          // Inject missing fields
          userData['email'] = request.email;
          userData['role'] = userData['role'] ?? 'seller';
          return UserModel.fromJson(userData);
        }
        throw ServerException(message: 'Invalid response format');
      } else {
        throw ServerException(message: 'Registration failed');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Registration failed'));
    }
  }

  @override
  Future<void> requestOtp(OtpRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.requestOtp,
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return;
      } else {
        throw ServerException(message: 'Failed to send OTP');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to send OTP'));
    }
  }

  @override
  Future<void> forgotPassword(ForgotPasswordRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.forgotPassword,
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return;
      } else {
        throw ServerException(message: 'Failed to send OTP');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to send OTP'));
    }
  }

  @override
  Future<UserModel> verifyOtp(VerifyOtpRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.verifyOtp,
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          data['email'] = request.email;
          data['role'] = data['role'] ?? 'seller';
        }
        return UserModel.fromJson(data);
      } else {
        throw ServerException(message: 'OTP Verification failed');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'OTP Verification failed'),
      );
    }
  }

  @override
  Future<void> resetPassword(ResetPasswordRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.resetPassword,
        queryParameters: {'email': request.email},
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
      } else {
        throw ServerException(message: 'Reset Password failed');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Reset Password failed'));
    }
  }

  @override
  Future<void> logout(LogoutRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.logout,
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return;
      } else {
        throw ServerException(message: 'Logout failed');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Logout failed'));
    }
  }

  @override
  Future<UserModel> refreshToken(RefreshTokenRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConfig.refresh,
        data: request.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          data['role'] = data['role'] ?? 'seller';
        }
        return UserModel.fromJson(data);
      } else {
        throw ServerException(message: 'Token Refresh failed');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Token Refresh failed'));
    }
  }

  String _handleError(dynamic e, String defaultMessage) {
    if (e is DioException) {
      if (e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic>) {
          if (data['detail'] != null) {
            final detail = data['detail'];
            if (detail is List && detail.isNotEmpty) {
              return detail[0]['msg'] ?? defaultMessage;
            } else if (detail is String) {
              return detail;
            }
          }
          return data['message'] ??
              data['error'] ??
              data['detail']?.toString() ??
              defaultMessage;
        }
      }
      return e.message ?? defaultMessage;
    }
    return e.toString();
  }
}
