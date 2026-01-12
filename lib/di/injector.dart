import 'package:get_it/get_it.dart';
import '../core/network/dio_client.dart';
import '../data/datasources/analytics_remote_ds.dart';
import '../data/datasources/auth_remote_ds.dart';
import '../data/datasources/chat_remote_ds.dart';
import '../data/datasources/lead_remote_ds.dart';
import '../data/datasources/product_remote_ds.dart';
import '../data/repositories_impl/analytics_repository_impl.dart';
import '../data/repositories_impl/auth_repository_impl.dart';
import '../data/repositories_impl/chat_repository_impl.dart';
import '../data/repositories_impl/lead_repository_impl.dart';
import '../data/repositories_impl/product_repository_impl.dart';
import '../domain/repositories/analytics_repository.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/chat_repository.dart';
import '../domain/repositories/lead_repository.dart';
import '../domain/repositories/product_repository.dart';
import '../presentation/analytics/providers/analytics_provider.dart';
import '../presentation/auth/providers/auth_provider.dart';
import '../presentation/chat/providers/chat_provider.dart';
import '../presentation/leads/providers/lead_provider.dart';
import '../presentation/products/providers/product_provider.dart';

final getIt = GetIt.instance;

class Injector {
  static Future<void> init() async {
    // Network
    getIt.registerLazySingleton<DioClient>(() => DioClient());

    // Data Sources
    getIt.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<AnalyticsRemoteDataSource>(
      () => AnalyticsRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<ProductRemoteDataSource>(
      () => ProductRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<LeadRemoteDataSource>(
      () => LeadRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImpl(dioClient: getIt()),
    );

    // Repositories
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<AnalyticsRepository>(
      () => AnalyticsRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<LeadRepository>(
      () => LeadRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<ChatRepository>(
      () => ChatRepositoryImpl(remoteDataSource: getIt()),
    );

    // Providers / ViewModels
    // We register as Factory so that we get a fresh instance if needed,
    // or Singleton if we want global auth state. Singleton is better for Auth.
    getIt.registerLazySingleton<AuthViewModel>(
      () => AuthViewModel(authRepository: getIt()),
    );
    getIt.registerLazySingleton<AnalyticsViewModel>(
      () => AnalyticsViewModel(analyticsRepository: getIt()),
    );
    getIt.registerLazySingleton<ProductViewModel>(
      () => ProductViewModel(productRepository: getIt()),
    );
    getIt.registerLazySingleton<LeadViewModel>(
      () => LeadViewModel(leadRepository: getIt()),
    );
    getIt.registerLazySingleton<ChatViewModel>(
      () => ChatViewModel(chatRepository: getIt()),
    );
  }
}
