import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/app_theme.dart';
import 'di/injector.dart';
import 'presentation/analytics/providers/analytics_provider.dart';
import 'presentation/auth/providers/auth_provider.dart';
import 'presentation/chat/providers/chat_provider.dart';
import 'presentation/leads/providers/lead_provider.dart';
import 'presentation/products/providers/product_provider.dart';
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
        ChangeNotifierProvider(create: (_) => getIt<LeadViewModel>()),
        ChangeNotifierProvider(create: (_) => getIt<ChatViewModel>()),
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
