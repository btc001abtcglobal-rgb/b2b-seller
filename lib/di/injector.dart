import 'package:get_it/get_it.dart';
import '../core/network/dio_client.dart';
import '../data/datasources/analytics_remote_ds.dart';
import '../data/datasources/auth_remote_ds.dart';
import '../data/datasources/business_remote_ds.dart';
import '../data/datasources/chat_remote_ds.dart';
import '../data/datasources/lead_remote_ds.dart';
import '../data/datasources/product_remote_ds.dart';
import '../data/datasources/product_upload_ds.dart';
import '../data/datasources/rfq_remote_ds.dart';
import '../data/datasources/order_remote_ds.dart';
import '../data/datasources/subscription_remote_ds.dart';
import '../data/datasources/verification_remote_ds.dart';
import '../data/datasources/notification_remote_ds.dart';
import '../data/repositories_impl/analytics_repository_impl.dart';
import '../data/repositories_impl/auth_repository_impl.dart';
import '../data/repositories_impl/business_repository_impl.dart';
import '../data/repositories_impl/chat_repository_impl.dart';
import '../data/repositories_impl/lead_repository_impl.dart';
import '../data/repositories_impl/product_repository_impl.dart';
import '../data/repositories_impl/rfq_repository_impl.dart';
import '../data/repositories_impl/order_repository_impl.dart';
import '../data/repositories_impl/subscription_repository_impl.dart';
import '../data/repositories_impl/verification_repository_impl.dart';
import '../data/repositories_impl/notification_repository_impl.dart';
import '../domain/repositories/analytics_repository.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/business_repository.dart';
import '../domain/repositories/chat_repository.dart';
import '../domain/repositories/lead_repository.dart';
import '../domain/repositories/product_repository.dart';
import '../domain/repositories/rfq_repository.dart';
import '../domain/repositories/order_repository.dart';
import '../domain/repositories/subscription_repository.dart';
import '../domain/repositories/verification_repository.dart';
import '../domain/repositories/notification_repository.dart';
import '../presentation/analytics/providers/analytics_provider.dart';
import '../presentation/auth/providers/auth_provider.dart';
import '../presentation/business_profile/providers/business_provider.dart';
import '../presentation/chat/providers/chat_provider.dart';
import '../presentation/leads/providers/lead_provider.dart';
import '../presentation/products/providers/product_provider.dart';
import '../presentation/products/providers/product_form_provider.dart';
import '../presentation/rfq/providers/rfq_provider.dart';
import '../presentation/orders/providers/order_provider.dart';
import '../presentation/subscription/providers/subscription_provider.dart';
import '../presentation/verification/providers/verification_provider.dart';
import '../presentation/notifications/providers/notification_provider.dart';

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
    getIt.registerLazySingleton<ProductUploadDataSource>(
      () => ProductUploadDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<LeadRemoteDataSource>(
      () => LeadRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<ChatRemoteDataSource>(
      () => ChatRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<BusinessRemoteDataSource>(
      () => BusinessRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<RfqRemoteDataSource>(
      () => RfqRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<OrderRemoteDataSource>(
      () => OrderRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<SubscriptionRemoteDataSource>(
      () => SubscriptionRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<VerificationRemoteDataSource>(
      () => VerificationRemoteDataSourceImpl(dioClient: getIt()),
    );
    getIt.registerLazySingleton<NotificationRemoteDataSource>(
      () => NotificationRemoteDataSourceImpl(dioClient: getIt()),
    );

    // Repositories
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<AnalyticsRepository>(
      () => AnalyticsRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<ProductRepository>(
      () => ProductRepositoryImpl(
        remoteDataSource: getIt(),
        uploadDataSource: getIt(),
      ),
    );
    getIt.registerLazySingleton<LeadRepository>(
      () => LeadRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<ChatRepository>(
      () => ChatRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<BusinessRepository>(
      () => BusinessRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<RfqRepository>(
      () => RfqRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<OrderRepository>(
      () => OrderRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<SubscriptionRepository>(
      () => SubscriptionRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<VerificationRepository>(
      () => VerificationRepositoryImpl(remoteDataSource: getIt()),
    );
    getIt.registerLazySingleton<NotificationRepository>(
      () => NotificationRepositoryImpl(remoteDataSource: getIt()),
    );

    // Providers / ViewModels
    getIt.registerLazySingleton<AuthViewModel>(
      () => AuthViewModel(authRepository: getIt()),
    );
    getIt.registerLazySingleton<AnalyticsViewModel>(
      () => AnalyticsViewModel(analyticsRepository: getIt()),
    );
    getIt.registerLazySingleton<ProductViewModel>(
      () => ProductViewModel(productRepository: getIt()),
    );
    getIt.registerFactory<ProductFormProvider>(() => ProductFormProvider());
    getIt.registerLazySingleton<LeadViewModel>(
      () => LeadViewModel(leadRepository: getIt()),
    );
    getIt.registerLazySingleton<ChatViewModel>(
      () => ChatViewModel(chatRepository: getIt()),
    );
    getIt.registerLazySingleton<BusinessViewModel>(
      () => BusinessViewModel(businessRepository: getIt()),
    );
    getIt.registerLazySingleton<RfqViewModel>(
      () => RfqViewModel(rfqRepository: getIt()),
    );
    getIt.registerLazySingleton<OrderViewModel>(
      () => OrderViewModel(orderRepository: getIt()),
    );
    getIt.registerLazySingleton<SubscriptionViewModel>(
      () => SubscriptionViewModel(subscriptionRepository: getIt()),
    );
    getIt.registerLazySingleton<VerificationViewModel>(
      () => VerificationViewModel(repository: getIt()),
    );
    getIt.registerLazySingleton<NotificationViewModel>(
      () => NotificationViewModel(notificationRepository: getIt()),
    );
  }
}
