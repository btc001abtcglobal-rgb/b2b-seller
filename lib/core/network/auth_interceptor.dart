import 'package:dio/dio.dart';
import '../../di/injector.dart';
import '../../presentation/auth/providers/auth_provider.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Get AuthViewModel from getIt
    try {
      final authViewModel = getIt<AuthViewModel>();
      final token = authViewModel.user?.token;

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (e) {
      // AuthViewModel might not be registered yet or other issues
      // We can just proceed without the token for now
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // Handle 401 specifically here if needed,
      // e.g. navigate to login or try refresh token
    }
    super.onError(err, handler);
  }
}
