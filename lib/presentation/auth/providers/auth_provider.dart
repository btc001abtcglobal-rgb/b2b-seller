import 'package:flutter/material.dart';
import '../../../core/errors/failure.dart';
import '../../../data/models/auth/auth_request_models.dart';
import '../../../data/models/auth/forgot_password_models.dart';
import '../../../domain/entities/user_entity.dart';
import '../../../domain/repositories/auth_repository.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;

  AuthViewModel({required AuthRepository authRepository})
    : _authRepository = authRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  UserEntity? _user;
  UserEntity? get user => _user;

  void _setLoading(bool value) {
    _isLoading = value;
    if (value) _error = null;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    try {
      final request = LoginRequest(email: email, password: password);
      _user = await _authRepository.login(request);
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> register(RegisterRequest request) async {
    _setLoading(true);
    try {
      _user = await _authRepository.register(request);
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> requestOtp(String email) async {
    _setLoading(true);
    try {
      final request = OtpRequest(email: email);
      await _authRepository.requestOtp(request);
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> forgotPassword(String email) async {
    _setLoading(true);
    try {
      final request = ForgotPasswordRequest(email: email);
      await _authRepository.forgotPassword(request);
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> verifyOtp(String email, String code) async {
    _setLoading(true);
    try {
      final request = VerifyOtpRequest(email: email, code: code);
      final user = await _authRepository.verifyOtp(request);
      // We might want to store this user/token temporarily
      _user = user;
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> resetPassword(String email, String newPassword) async {
    _setLoading(true);
    try {
      final request = ResetPasswordRequest(
        email: email,
        newPassword: newPassword,
      );
      await _authRepository.resetPassword(request);
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> logout() async {
    if (_user?.refreshToken == null) {
      _user = null; // Just clear local if no token
      notifyListeners();
      return true;
    }
    _setLoading(true);
    try {
      final request = LogoutRequest(refreshToken: _user!.refreshToken!);
      await _authRepository.logout(request);
      _user = null;
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  Future<bool> refreshToken() async {
    if (_user?.refreshToken == null) return false;
    _setLoading(true);
    try {
      final request = RefreshTokenRequest(refreshToken: _user!.refreshToken!);
      final newUser = await _authRepository.refreshToken(request);
      // Merge or replace user. Since response might be partial, we should be careful.
      // But for now, we'll replace and assume we can re-fetch profile if needed,
      // OR we just update the tokens.
      // Given the backend response for refresh has seller_id (userId), access_token, refresh_token.
      // We can update those fields.
      _user = UserEntity(
        userId: newUser.userId,
        email: _user?.email ?? '', // Keep existing email
        role: _user?.role ?? 'seller', // Keep existing role
        business: _user?.business, // Keep existing business
        token: newUser.token,
        refreshToken: newUser.refreshToken,
      );
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }
}
