import '/core/errors/exceptions.dart';
import '/core/errors/failure.dart';
import '/data/datasources/auth_remote_ds.dart';
import '/data/models/auth/auth_request_models.dart';
import '/data/models/auth/forgot_password_models.dart';
import '/domain/entities/user_entity.dart';
import '/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserEntity> login(LoginRequest request) async {
    try {
      final userModel = await remoteDataSource.login(request);
      return userModel;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<UserEntity> register(RegisterRequest request) async {
    try {
      final userModel = await remoteDataSource.register(request);
      return userModel;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> requestOtp(OtpRequest request) async {
    try {
      await remoteDataSource.requestOtp(request);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> forgotPassword(ForgotPasswordRequest request) async {
    try {
      await remoteDataSource.forgotPassword(request);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<UserEntity> verifyOtp(VerifyOtpRequest request) async {
    try {
      final userModel = await remoteDataSource.verifyOtp(request);
      return userModel;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> resetPassword(ResetPasswordRequest request) async {
    try {
      await remoteDataSource.resetPassword(request);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> logout(LogoutRequest request) async {
    try {
      await remoteDataSource.logout(request);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<UserEntity> refreshToken(RefreshTokenRequest request) async {
    try {
      final userModel = await remoteDataSource.refreshToken(request);
      return userModel;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }
}
