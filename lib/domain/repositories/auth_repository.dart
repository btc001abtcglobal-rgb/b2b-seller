import '/data/models/auth/auth_request_models.dart';
import '/data/models/auth/forgot_password_models.dart';
import '/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(LoginRequest request);
  Future<UserEntity> register(RegisterRequest request);
  Future<void> requestOtp(OtpRequest request);
  Future<void> forgotPassword(ForgotPasswordRequest request);
  Future<UserEntity> verifyOtp(VerifyOtpRequest request);
  Future<void> resetPassword(ResetPasswordRequest request);
  Future<void> logout(LogoutRequest request);
  Future<UserEntity> refreshToken(RefreshTokenRequest request);
}
