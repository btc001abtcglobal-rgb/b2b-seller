class RouteNames {
  static const String splash = '/';
  static const String accountType = '/account-type';
  static const String login = '/login';
  static const String registration = '/registration';
  static const String forgotPassword = '/forgot-password';
  static const String otpVerification = '/otp-verification';
  static const String resetPassword = '/reset-password';
  // Dashboard
  static const String mainNavigation = '/main';
  static const String dashboard = '/dashboard';
  static const String announcements = '/announcements';
  static const String notificationCenter = '/notification-center';
  static const String profileCompletion = '/profile-completion';
  static const String aiAssistant = '/ai-assistant';

  // Products
  static const String productList = '/product-list';
  static const String productDetail = '/product-detail';
  static const String addProductBasic = '/add-product-basic';
  static const String addProductMedia = '/add-product-media';
  static const String addProductPriceMoq = '/add-product-price-moq';
  static const String addProductSpecification = '/add-product-specification';
  static const String addProductPrice = '/add-product-price';
  static const String addProductSpec = '/add-product-spec';
  static const String editProduct = '/edit-product';
  static const String productPreview = '/product-preview';
  static const String productStatus = '/product-status';
  static const String stockManagement = '/stock-management';

  // Leads & Sales
  static const String leadList = '/lead-list';
  static const String leadDetail = '/lead-detail';
  static const String salesAnalytics = '/sales-analytics';

  // RFQ
  static const String rfqList = '/rfq-list';
  static const String rfqDetail = '/rfq-detail';
  static const String submitQuote = '/submit-quote';

  // Business Profile
  static const String viewProfile = '/view-profile';
  static const String editProfile = '/edit-profile';
  static const String descriptionCertification = '/description-certification';
  static const String uploadLogoBanner = '/upload-logo-banner';
  static const String workingHoursContact = '/working-hours-contact';
  static const String publicProfilePreview = '/public-profile-preview';

  // Verification
  static const String businessDetails = '/business-details';
  static const String documentUpload = '/document-upload';
  static const String serviceArea = '/service-area';
  static const String verificationStatus = '/verification-status';
  static const String rejectionReason = '/rejection-reason';

  // Chat
  static const String chatInbox = '/chat-inbox';
  static const String chat = '/chat';
  static const String enquiryChatThread = '/enquiry-chat-thread';
  static const String chatSettings = '/chat-settings';
  static const String mediaPreview = '/media-preview';
  static const String quickReplyTemplates = '/quick-reply-templates';

  // Subscription
  static const String subscriptionPlans = '/subscription-plans';
  static const String currentPlan = '/current-plan';
  static const String upgradePlan = '/upgrade-plan';
  static const String paymentGateway = '/payment-gateway';
  static const String paymentStatus = '/payment-status';
  static const String gstInvoice = '/gst-invoice';

  // Analytics
  static const String analyticsDashboard = '/analytics-dashboard';
  static const String productPerformance = '/product-performance';
  static const String profileViews = '/profile-views';
  static const String leadConversion = '/lead-conversion';
  static const String locationDemand = '/location-demand';

  // Settings
  static const String accountSettings = '/account-settings';
  static const String changeMobileEmail = '/change-mobile-email';
  static const String passwordPin = '/password-pin';
  static const String privacySecurity = '/privacy-security';
  static const String faq = '/faq';
  static const String helpSupport = '/help-support';
  static const String raiseTicket = '/raise-ticket';
  static const String termsConditions = '/terms-conditions';
  static const String aboutApp = '/about-application';
  static const String logoutDeactivate = '/logout-deactivate';

  // Orders
  static const String orderList = '/order-list';
  static const String orderDetail = '/order-detail';
  static const String shipmentTracking = '/shipment-tracking';

  // Remaining Leads
  static const String blockReportBuyer = '/block-report-buyer';
  static const String buyerRequirement = '/buyer-requirement';
  static const String callBuyer = '/call-buyer';
  static const String leadHistory = '/lead-history';
  static const String leadStatusUpdate = '/lead-status-update';

  // Error Handling
  static const String noInternet = '/no-internet';
  static const String serverError = '/server-error';
  static const String emptyState = '/empty-state';
  static const String maintenance = '/maintenance';

  // Onboarding
  static const String welcome = '/welcome';
  static const String tutorial = '/tutorial';
  static const String permissions = '/permissions';

  // Extras
  static const String notifications = '/notifications';
  static const String globalSearch = '/global-search';
  static const String languageSelection = '/language-selection';

  // New Routes - Auth & Onboarding
  static const String sessionExpired = '/session-expired';
  static const String deviceManagement = '/device-management';
  static const String accountReactivation = '/account-reactivation';

  // New Routes - Dashboard
  static const String actionCenter = '/action-center';
  static const String missedLeads = '/missed-leads';
  static const String leadSLACountdown = '/lead-sla-countdown';
  static const String performanceAlerts = '/performance-alerts';
  static const String subscriptionExpiryWarning =
      '/subscription-expiry-warning';

  // New Routes - Business Profile
  static const String trustScore = '/trust-score';
  static const String profileRanking = '/profile-ranking';

  // New Routes - Product Management
  static const String bulkUpload = '/bulk-upload';
  static const String bulkPriceUpdate = '/bulk-price-update';
  static const String productQuality = '/product-quality';
  static const String catalogHealth = '/catalog-health';
  static const String productVisibility = '/product-visibility';
  static const String seasonalAvailability = '/seasonal-availability';

  // New Routes - Leads & Enquiries
  static const String leadAssignmentRules = '/lead-assignment-rules';
  static const String leadSLAConfig = '/lead-sla-config';
  static const String leadNotes = '/lead-notes';
  static const String lostLeadAnalysis = '/lost-lead-analysis';
  static const String leadFollowupReminder = '/lead-followup-reminder';

  // New Routes - Chat & Communication
  static const String chatSLAIndicator = '/chat-sla-indicator';
  static const String businessHours = '/business-hours';
  static const String chatAnalytics = '/chat-analytics';
  static const String voiceNote = '/voice-note';

  // New Routes - Payments & Finance
  static const String walletBalance = '/wallet-balance';
  static const String refundAdjustment = '/refund-adjustment';
  static const String paymentFailureRecovery = '/payment-failure-recovery';

  // New Routes - Analytics & Reports
  static const String downloadReports = '/download-reports';
  static const String businessHealthReport = '/business-health-report';
  static const String categoryBenchmark = '/category-benchmark';
  static const String forecasting = '/forecasting';

  // New Routes - Notifications
  static const String notificationPreferences = '/notification-preferences';
  static const String silentHours = '/silent-hours';

  // New Routes - Legal & Compliance
  static const String termsHistory = '/terms-history';
  static const String gdprCompliance = '/gdpr-compliance';
  static const String policyViolation = '/policy-violation';

  // New Routes - System & Admin
  static const String featureRollout = '/feature-rollout';
  static const String maintenanceMode = '/maintenance-mode';
  static const String accountSuspension = '/account-suspension';
}
