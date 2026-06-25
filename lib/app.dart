import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'di/injector.dart';
import 'presentation/analytics/providers/analytics_provider.dart';
import 'presentation/auth/providers/auth_provider.dart';
import 'presentation/business_profile/providers/business_provider.dart';
import 'presentation/chat/providers/chat_provider.dart';
import 'presentation/leads/providers/lead_provider.dart';
import 'presentation/products/providers/product_provider.dart';
import 'presentation/products/providers/product_form_provider.dart';
import 'presentation/rfq/providers/rfq_provider.dart';
import 'presentation/orders/providers/order_provider.dart';
import 'presentation/subscription/providers/subscription_provider.dart';
import 'presentation/verification/providers/verification_provider.dart';
import 'presentation/notifications/providers/notification_provider.dart';
import 'routes/route_names.dart';
import 'routes/route_generator.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => getIt<AuthViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<AnalyticsViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<ProductViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<ProductFormProvider>()),
        ChangeNotifierProvider(create: (_) => getIt<LeadViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<ChatViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<BusinessViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<RfqViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<OrderViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<SubscriptionViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<VerificationViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<NotificationViewModel>()),
      ],
      child: MaterialApp(
        title: 'B2B Seller',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: RouteNames.splash,
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}
