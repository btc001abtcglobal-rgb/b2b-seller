class ApiConfig {
  static const String baseUrl =
      'https://synaptical-handlike-betsy.ngrok-free.dev/api/v1';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // --- Auth & Security ---
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String requestOtp = '/auth/otp/request';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyOtp = '/auth/otp/verify';
  static const String resetPassword = '/auth/reset-password';
  static const String logout = '/auth/logout';
  static const String refresh = '/auth/refresh';

  // --- Onboarding ---
  static const String accountType = '/onboarding/account-type';
  static const String completeProfile = '/onboarding/seller-registration';

  // --- Analytics ---
  static const String dashboardSummary = '/analytics/summary';
  static const String productAnalytics = '/analytics/products';
  static const String leadAnalytics = '/analytics/leads';
  static const String locationDemand = '/analytics/location-demand';

  // --- Business Profile ---
  static const String updateProfileBasic = '/business-profile/profile/basic';
  static const String uploadLogo = '/business-profile/profile/upload/logo';
  static const String uploadBanner = '/business-profile/profile/upload/banner';
  static const String updateContact = '/business-profile/profile/contact';

  // --- Catalog (Products) ---
  static const String products = '/catalog';
  static String productById(String id) => '/catalog/$id';
  static String productPricing(String id) => '/catalog/$id/pricing';

  // --- Leads ---
  static const String leadsList = '/leads';
  static String leadCall(String id) => '/leads/$id/call';
  static String blockBuyer(String id) => '/leads/$id/block';

  // --- Chat ---
  static const String chatInbox = '/chat/inbox';
  static String chatMessages(String id) => '/chat/conversations/$id/messages';
  static const String quickReplies = '/chat/quick-replies';

  // --- Orders ---
  static const String sellerOrders = '/orders/seller';
  static String updateOrderStatus(String id) => '/orders/$id/status';

  // --- Subscription ---
  static const String subscriptionPlans = '/subscription/plans';
  static const String currentSubscription = '/subscription/current';
  static const String upgradeSubscription = '/subscription/upgrade';
  static const String invoices = '/subscription/invoices';

  // --- Notifications ---
  static const String notifications = '/notifications';
  static const String notificationStats = '/notifications/stats';
  static const String notificationPreferences = '/notifications/preferences';

  // --- Settings & Support ---
  static const String changeAuthPassword = '/settings/change-password';
  static const String changeAuthContact = '/settings/change-contact';
  static const String faqs = '/settings/faqs';
  static const String supportTicket = '/settings/support/ticket';
}
