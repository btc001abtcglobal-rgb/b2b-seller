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
  static const String onboardingStep1 = '/onboarding/step1';
  static const String onboardingStep2 = '/onboarding/step2';
  static const String verificationStatus = '/verification/status';
  static const String uploadVerificationDoc = '/verification/upload';

  // --- Dashboard & Metrics ---
  static const String dashboardMetrics = '/dashboard/metrics';
  static const String dashboardOrderStats = '/dashboard/order-statistics';
  static const String dashboardProfileCompletion =
      '/dashboard/profile-completion';
  static const String dashboardSummary = '/analytics/summary';
  static const String productAnalytics = '/analytics/products';
  static const String leadAnalytics = '/analytics/leads';

  // --- Business Profile ---
  static const String getProfile = '/business-profile/profile';
  static const String updateProfileBasic = '/business-profile/profile/basic';
  static const String updateProfileMedia = '/business-profile/profile/media';
  static const String uploadLogo = '/business-profile/profile/upload/logo';
  static const String uploadBanner = '/business-profile/profile/upload/banner';
  static const String updateContact = '/business-profile/profile/contact';

  // --- Products (Internal Seller View) ---
  static const String products = '/products/';
  static String productById(String id) => '/products/$id';
  static String productPricing(String id) => '/products/$id/pricing';
  static String productMedia(String id) => '/products/$id/media';
  static String productSpecifications(String id) =>
      '/products/$id/specifications';
  static const String categories = '/products/categories';

  // --- Leads ---
  static const String leadsList = '/leads/';
  static String leadById(String id) => '/leads/$id';
  static String leadRequirements(String id) => '/leads/$id/requirements';
  static String leadCall(String id) => '/leads/$id/call';
  static String leadHistory(String id) => '/leads/$id/history';
  static String blockBuyer(String id) => '/leads/$id/block';
  static const String leadStats = '/leads/statistics/summary';
  static String updateLeadStatus(String id) => '/leads/$id/status';
  static String unblockBuyer(String id) => '/leads/$id/unblock';
  static String reportBuyer(String id) => '/leads/$id/report';

  // --- Chat ---
  static const String chatInbox = '/chat/inbox';
  static String chatMessages(String id) => '/chat/conversations/$id/messages';
  static const String startConversation = '/chat/conversations';
  static const String quickReplies = '/chat/quick-replies';

  // --- Orders ---
  static const String sellerOrders = '/orders/seller';
  static String orderDetail(String id) => '/orders/$id';
  static String updateOrderStatus(String id) => '/orders/$id/status';

  // --- RFQ (New) ---
  static const String rfqList = '/rfq/';
  static String rfqById(String id) => '/rfq/$id';
  static String submitQuote(String rfqId) => '/rfq/$rfqId/quotes';

  // --- Subscription ---
  static const String subscriptionPlans = '/subscription/plans';
  static const String currentSubscription = '/subscription/current';
  static const String upgradeSubscription = '/subscription/upgrade';
  static const String invoices = '/subscription/invoices';

  // --- Notifications ---
  static const String notifications = '/notifications';
  static String markNotificationRead(String id) => '/notifications/$id/read';
  static const String markAllNotificationsRead = '/notifications/read-all';
  static String deleteNotification(String id) => '/notifications/$id';
  static const String notificationStats = '/notifications/stats';
  static const String notificationPreferences = '/notifications/preferences';

  // --- Settings & Support ---
  static const String accountSettings = '/settings/account';
  static const String changeAuthPassword = '/settings/change-password';
  static const String changeAuthContact = '/settings/change-contact';
  static const String supportTicket = '/settings/support/ticket';
  static const String faqs = '/settings/faqs';
}
