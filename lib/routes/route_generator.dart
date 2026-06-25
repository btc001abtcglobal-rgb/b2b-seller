import 'package:flutter/material.dart';
import 'route_names.dart';
import '../presentation/orders/screens/order_list_screen.dart';
import '../presentation/orders/screens/order_detail_screen.dart';
import '../data/models/order/order_model.dart';
import '../presentation/orders/screens/shipment_tracking_screen.dart';
import '../presentation/auth/screens/splash_screen.dart';
import '../presentation/auth/screens/account_type_screen.dart';
import '../presentation/auth/screens/login_screen.dart';
import '../presentation/auth/screens/seller_registration_screen.dart';
import '../presentation/auth/screens/forgot_password_screen.dart';
import '../presentation/auth/screens/otp_verification_screen.dart';
import '../presentation/auth/screens/reset_password_screen.dart';
import '../presentation/dashboard/screens/seller_home_screen.dart';
import '../presentation/dashboard/screens/announcements_screen.dart';
import '../presentation/dashboard/screens/notification_center_screen.dart';
import '../presentation/dashboard/screens/profile_completion_screen.dart';
import '../presentation/ai/screens/ai_assistant_screen.dart';
import '../presentation/products/screens/product_list_screen.dart';
import '../presentation/products/screens/product_detail_screen.dart';
import '../presentation/products/screens/add_product_basic_screen.dart';
import '../presentation/products/screens/add_product_media_screen.dart';
import '../presentation/products/screens/add_product_price_moq_screen.dart';
import '../presentation/products/screens/add_product_specification_screen.dart';
import '../presentation/products/screens/edit_product_screen.dart';
import '../presentation/products/screens/product_preview_screen.dart';
import '../presentation/products/screens/product_status_screen.dart';
import '../presentation/products/screens/stock_management_screen.dart';

import '../presentation/leads/screens/lead_list_screen.dart';
import '../presentation/leads/screens/lead_detail_screen.dart';
import '../presentation/leads/screens/sales_analytics_screen.dart';

// Business Profile
import '../presentation/business_profile/screens/view_profile_screen.dart';
import '../presentation/business_profile/screens/edit_profile_screen.dart';
import '../presentation/business_profile/screens/description_certification_screen.dart';
import '../presentation/business_profile/screens/upload_logo_banner_screen.dart';
import '../presentation/business_profile/screens/working_hours_contact_screen.dart';
import '../presentation/business_profile/screens/public_profile_preview_screen.dart';

// Verification
import '../presentation/verification/screens/business_details_screen.dart';
import '../presentation/verification/screens/document_upload_screen.dart';
import '../presentation/onboarding/screens/service_area_screen.dart';
import '../presentation/verification/screens/verification_status_screen.dart';
import '../presentation/verification/screens/rejection_reason_screen.dart';

// Chat
import '../presentation/chat/screens/chat_inbox_screen.dart';
import '../presentation/chat/screens/chat_screen.dart';
import '../presentation/chat/screens/quick_reply_templates_screen.dart';
import '../presentation/chat/screens/enquiry_chat_thread_screen.dart';
import '../presentation/chat/screens/chat_settings_screen.dart';
import '../presentation/chat/screens/media_preview_screen.dart';

// Subscription
import '../presentation/subscription/screens/subscription_plans_screen.dart';
import '../presentation/subscription/screens/current_plan_screen.dart';
import '../presentation/subscription/screens/upgrade_plan_screen.dart';
import '../presentation/subscription/screens/payment_gateway_screen.dart';
import '../presentation/subscription/screens/payment_status_screen.dart';
import '../presentation/subscription/screens/gst_invoice_screen.dart';

// Analytics
import '../presentation/analytics/screens/analytics_dashboard_screen.dart';
import '../presentation/analytics/screens/product_performance_screen.dart';
import '../presentation/analytics/screens/profile_views_screen.dart';
import '../presentation/analytics/screens/lead_conversion_screen.dart';
import '../presentation/analytics/screens/location_demand_screen.dart';

// Settings
import '../presentation/settings/screens/account_settings_screen.dart';
import '../presentation/settings/screens/change_mobile_email_screen.dart';
import '../presentation/settings/screens/password_pin_screen.dart';
import '../presentation/settings/screens/privacy_security_screen.dart';
import '../presentation/settings/screens/faq_screen.dart';
import '../presentation/settings/screens/help_support_screen.dart';
import '../presentation/settings/screens/raise_ticket_screen.dart';

import '../presentation/settings/screens/terms_conditions_screen.dart';
import '../presentation/settings/screens/about_app_screen.dart';
import '../presentation/settings/screens/logout_deactivate_screen.dart';

// Remaining Leads
import '../presentation/leads/screens/block_report_buyer_screen.dart';
import '../presentation/leads/screens/buyer_requirement_screen.dart';
import '../presentation/leads/screens/call_buyer_screen.dart';
import '../presentation/leads/screens/lead_history_screen.dart';
import '../presentation/leads/screens/lead_status_update_screen.dart';

// Error Handling
import '../presentation/error/screens/no_internet_screen.dart';
import '../presentation/error/screens/server_error_screen.dart';
import '../presentation/error/screens/empty_state_screen.dart';
import '../presentation/error/screens/maintenance_screen.dart';

// Onboarding
import '../presentation/onboarding/screens/welcome_screen.dart';
import '../presentation/onboarding/screens/tutorial_screen.dart';
import '../presentation/onboarding/screens/permissions_screen.dart';

// Extras
import '../presentation/extras/screens/notifications_screen.dart';
import '../presentation/extras/screens/global_search_screen.dart';
import '../presentation/extras/screens/language_selection_screen.dart';

// New Screens - Auth & Onboarding
import '../presentation/auth/screens/session_expired_screen.dart';
import '../presentation/auth/screens/device_management_screen.dart';
import '../presentation/auth/screens/account_reactivation_screen.dart';

// New Screens - Dashboard
import '../presentation/dashboard/screens/action_center_screen.dart';
import '../presentation/dashboard/screens/missed_leads_screen.dart';
import '../presentation/dashboard/screens/lead_sla_countdown_screen.dart';
import '../presentation/dashboard/screens/performance_alerts_screen.dart';
import '../presentation/dashboard/screens/subscription_expiry_warning_screen.dart';

// New Screens - Business Profile
import '../presentation/business_profile/screens/trust_score_screen.dart';
import '../presentation/business_profile/screens/profile_ranking_screen.dart';

// New Screens - Product Management
import '../presentation/products/screens/bulk_upload_screen.dart';
import '../presentation/products/screens/bulk_price_update_screen.dart';
import '../presentation/products/screens/product_quality_screen.dart';
import '../presentation/products/screens/catalog_health_screen.dart';
import '../presentation/products/screens/product_visibility_screen.dart';
import '../presentation/products/screens/seasonal_availability_screen.dart';

// New Screens - Leads & Enquiries
import '../presentation/leads/screens/lead_assignment_rules_screen.dart';
import '../presentation/leads/screens/lead_sla_config_screen.dart';
import '../presentation/leads/screens/lead_notes_screen.dart';
import '../presentation/leads/screens/lost_lead_analysis_screen.dart';
import '../presentation/leads/screens/lead_followup_reminder_screen.dart';

// New Screens - Chat & Communication
import '../presentation/chat/screens/chat_sla_indicator_screen.dart';
import '../presentation/chat/screens/business_hours_screen.dart';
import '../presentation/chat/screens/chat_analytics_screen.dart';
import '../presentation/chat/screens/voice_note_screen.dart';

// New Screens - Payments & Finance
import '../presentation/payments/screens/wallet_balance_screen.dart';
import '../presentation/payments/screens/refund_adjustment_screen.dart';
import '../presentation/payments/screens/payment_failure_recovery_screen.dart';

// New Screens - Analytics & Reports
import '../presentation/analytics/screens/download_reports_screen.dart';
import '../presentation/analytics/screens/business_health_report_screen.dart';
import '../presentation/analytics/screens/category_benchmark_screen.dart';
import '../presentation/analytics/screens/forecasting_screen.dart';

// New Screens - Notifications
import '../presentation/notifications/screens/notification_preferences_screen.dart';
import '../presentation/notifications/screens/silent_hours_screen.dart';

// New Screens - Legal & Compliance
import '../presentation/legal/screens/terms_history_screen.dart';
import '../presentation/legal/screens/gdpr_compliance_screen.dart';
import '../presentation/legal/screens/policy_violation_screen.dart';

// New Screens - System & Admin
import '../presentation/system/screens/feature_rollout_screen.dart';
import '../presentation/system/screens/maintenance_mode_screen.dart';
import '../presentation/system/screens/account_suspension_screen.dart';

// RFQ
import '../presentation/rfq/screens/rfq_list_screen.dart';
import '../presentation/rfq/screens/rfq_detail_screen.dart';
import '../presentation/rfq/screens/submit_quote_screen.dart';
import '../domain/entities/rfq/rfq.dart';
import '../domain/entities/product/product.dart' as entities;
import '../domain/entities/lead/lead.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case RouteNames.accountType:
        return MaterialPageRoute(builder: (_) => const AccountTypeScreen());
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case RouteNames.registration:
        return MaterialPageRoute(
          builder: (_) => const SellerRegistrationScreen(),
        );
      case RouteNames.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case RouteNames.otpVerification:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (_) =>
              OtpVerificationScreen(destination: args['destination'] ?? 'User'),
        );
      case RouteNames.resetPassword:
        return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());
      case RouteNames.mainNavigation:
        return MaterialPageRoute(builder: (_) => const SellerHomeScreen());
      case RouteNames.dashboard:
        return MaterialPageRoute(builder: (_) => const SellerHomeScreen());
      case RouteNames.announcements:
        return MaterialPageRoute(builder: (_) => const AnnouncementsScreen());
      case RouteNames.notificationCenter:
        return MaterialPageRoute(
          builder: (_) => const NotificationCenterScreen(),
        );
      case RouteNames.profileCompletion:
        return MaterialPageRoute(
          builder: (_) => const ProfileCompletionScreen(),
        );
      case RouteNames.aiAssistant:
        return MaterialPageRoute(builder: (_) => const AIAssistantScreen());

      // Products
      case RouteNames.productList:
        return MaterialPageRoute(builder: (_) => const ProductListScreen());
      case RouteNames.productDetail:
        final product = settings.arguments as entities.Product;
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
        );
      case RouteNames.addProductBasic:
        return MaterialPageRoute(builder: (_) => const AddProductBasicScreen());
      case RouteNames.addProductMedia:
        return MaterialPageRoute(builder: (_) => const AddProductMediaScreen());
      case RouteNames.addProductPriceMoq:
        return MaterialPageRoute(
          builder: (_) => const AddProductPriceMoqScreen(),
        );
      case RouteNames.addProductSpecification:
        return MaterialPageRoute(
          builder: (_) => const AddProductSpecificationScreen(),
        );
      case RouteNames.addProductPrice:
        return MaterialPageRoute(
          builder: (_) => const AddProductPriceMoqScreen(),
        );
      case RouteNames.addProductSpec:
        return MaterialPageRoute(
          builder: (_) => const AddProductSpecificationScreen(),
        );
      case RouteNames.editProduct:
        final product = settings.arguments as entities.Product;
        return MaterialPageRoute(
          builder: (_) => EditProductScreen(product: product),
        );
      case RouteNames.productPreview:
        return MaterialPageRoute(builder: (_) => const ProductPreviewScreen());
      case RouteNames.productStatus:
        return MaterialPageRoute(builder: (_) => const ProductStatusScreen());
      case RouteNames.stockManagement:
        return MaterialPageRoute(builder: (_) => const StockManagementScreen());

      // Leads & Sales
      case RouteNames.leadList:
        return MaterialPageRoute(builder: (_) => const LeadListScreen());
      case RouteNames.leadDetail:
        final lead = settings.arguments as Lead;
        return MaterialPageRoute(builder: (_) => LeadDetailScreen(lead: lead));
      case RouteNames.salesAnalytics:
        return MaterialPageRoute(builder: (_) => const SalesAnalyticsScreen());

      // RFQ
      case RouteNames.rfqList:
        return MaterialPageRoute(builder: (_) => const RfqListScreen());
      case RouteNames.rfqDetail:
        final rfq = settings.arguments as Rfq;
        return MaterialPageRoute(builder: (_) => RfqDetailScreen(rfq: rfq));
      case RouteNames.submitQuote:
        final rfq = settings.arguments as Rfq;
        return MaterialPageRoute(builder: (_) => SubmitQuoteScreen(rfq: rfq));

      // Business Profile
      case RouteNames.viewProfile:
        return MaterialPageRoute(builder: (_) => const ViewProfileScreen());
      case RouteNames.editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case RouteNames.descriptionCertification:
        return MaterialPageRoute(
          builder: (_) => const DescriptionCertificationScreen(),
        );
      case RouteNames.uploadLogoBanner:
        return MaterialPageRoute(
          builder: (_) => const UploadLogoBannerScreen(),
        );
      case RouteNames.workingHoursContact:
        return MaterialPageRoute(
          builder: (_) => const WorkingHoursContactScreen(),
        );
      case RouteNames.publicProfilePreview:
        return MaterialPageRoute(
          builder: (_) => const PublicProfilePreviewScreen(),
        );

      // Verification
      case RouteNames.businessDetails:
        return MaterialPageRoute(builder: (_) => const BusinessDetailsScreen());
      case RouteNames.documentUpload:
        return MaterialPageRoute(builder: (_) => const DocumentUploadScreen());
      case RouteNames.serviceArea:
        return MaterialPageRoute(builder: (_) => const ServiceAreaScreen());
      case RouteNames.verificationStatus:
        return MaterialPageRoute(
          builder: (_) => const VerificationStatusScreen(),
        );
      case RouteNames.rejectionReason:
        return MaterialPageRoute(builder: (_) => const RejectionReasonScreen());

      // Chat
      case RouteNames.chatInbox:
        return MaterialPageRoute(builder: (_) => const ChatInboxScreen());
      case RouteNames.chat:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) =>
              ChatScreen(chatId: args['chatId'], name: args['name']),
        );
      case RouteNames.enquiryChatThread:
        return MaterialPageRoute(
          builder: (_) => const EnquiryChatThreadScreen(),
        );
      case RouteNames.chatSettings:
        return MaterialPageRoute(builder: (_) => const ChatSettingsScreen());
      case RouteNames.mediaPreview:
        return MaterialPageRoute(builder: (_) => const MediaPreviewScreen());
      case RouteNames.quickReplyTemplates:
        return MaterialPageRoute(
          builder: (_) => const QuickReplyTemplatesScreen(),
        );

      // Subscription
      case RouteNames.subscriptionPlans:
        return MaterialPageRoute(
          builder: (_) => const SubscriptionPlansScreen(),
        );
      case RouteNames.currentPlan:
        return MaterialPageRoute(builder: (_) => const CurrentPlanScreen());
      case RouteNames.upgradePlan:
        return MaterialPageRoute(builder: (_) => const UpgradePlanScreen());
      case RouteNames.paymentGateway:
        return MaterialPageRoute(builder: (_) => const PaymentGatewayScreen());
      case RouteNames.paymentStatus:
        return MaterialPageRoute(builder: (_) => const PaymentStatusScreen());
      case RouteNames.gstInvoice:
        return MaterialPageRoute(builder: (_) => const GstInvoiceScreen());

      // Analytics
      case RouteNames.analyticsDashboard:
        return MaterialPageRoute(
          builder: (_) => const AnalyticsDashboardScreen(),
        );
      case RouteNames.productPerformance:
        return MaterialPageRoute(
          builder: (_) => const ProductPerformanceScreen(),
        );
      case RouteNames.profileViews:
        return MaterialPageRoute(builder: (_) => const ProfileViewsScreen());
      case RouteNames.leadConversion:
        return MaterialPageRoute(builder: (_) => const LeadConversionScreen());
      case RouteNames.locationDemand:
        return MaterialPageRoute(builder: (_) => const LocationDemandScreen());

      // Settings
      case RouteNames.accountSettings:
        return MaterialPageRoute(builder: (_) => const AccountSettingsScreen());
      case RouteNames.changeMobileEmail:
        return MaterialPageRoute(
          builder: (_) => const ChangeMobileEmailScreen(),
        );
      case RouteNames.passwordPin:
        return MaterialPageRoute(builder: (_) => const PasswordPinScreen());
      case RouteNames.privacySecurity:
        return MaterialPageRoute(builder: (_) => const PrivacySecurityScreen());
      case RouteNames.faq:
        return MaterialPageRoute(builder: (_) => const FaqScreen());
      case RouteNames.helpSupport:
        return MaterialPageRoute(builder: (_) => const HelpSupportScreen());
      case RouteNames.raiseTicket:
        return MaterialPageRoute(builder: (_) => const RaiseTicketScreen());
      case RouteNames.termsConditions:
        return MaterialPageRoute(builder: (_) => const TermsConditionsScreen());
      case RouteNames.aboutApp:
        return MaterialPageRoute(builder: (_) => const AboutAppScreen());
      case RouteNames.logoutDeactivate:
        return MaterialPageRoute(
          builder: (_) => const LogoutDeactivateScreen(),
        );

      // Orders
      case RouteNames.orderList:
        return MaterialPageRoute(builder: (_) => const OrderListScreen());
      case RouteNames.orderDetail:
        final order = settings.arguments as OrderModel;
        return MaterialPageRoute(
          builder: (_) => OrderDetailScreen(order: order),
        );
      case RouteNames.shipmentTracking:
        return MaterialPageRoute(
          builder: (_) => const ShipmentTrackingScreen(),
        );

      // Remaining Leads
      case RouteNames.blockReportBuyer:
        return MaterialPageRoute(
          builder: (_) => const BlockReportBuyerScreen(),
        );
      case RouteNames.buyerRequirement:
        return MaterialPageRoute(
          builder: (_) => const BuyerRequirementScreen(),
        );
      case RouteNames.callBuyer:
        return MaterialPageRoute(builder: (_) => const CallBuyerScreen());
      case RouteNames.leadHistory:
        return MaterialPageRoute(builder: (_) => const LeadHistoryScreen());
      case RouteNames.leadStatusUpdate:
        return MaterialPageRoute(
          builder: (_) => const LeadStatusUpdateScreen(),
        );

      // Error Handling
      case RouteNames.noInternet:
        return MaterialPageRoute(builder: (_) => const NoInternetScreen());
      case RouteNames.serverError:
        return MaterialPageRoute(builder: (_) => const ServerErrorScreen());
      case RouteNames.emptyState:
        return MaterialPageRoute(
          builder: (_) => const EmptyStateScreen(
            icon: Icons.inbox,
            title: 'No Items',
            description: 'There are no items to display',
          ),
        );
      case RouteNames.maintenance:
        return MaterialPageRoute(builder: (_) => const MaintenanceScreen());

      // Onboarding
      case RouteNames.welcome:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());
      case RouteNames.tutorial:
        return MaterialPageRoute(builder: (_) => const TutorialScreen());
      case RouteNames.permissions:
        return MaterialPageRoute(builder: (_) => const PermissionsScreen());

      // Extras
      case RouteNames.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());
      case RouteNames.globalSearch:
        return MaterialPageRoute(builder: (_) => const GlobalSearchScreen());
      case RouteNames.languageSelection:
        return MaterialPageRoute(
          builder: (_) => const LanguageSelectionScreen(),
        );

      // New Routes - Auth & Onboarding
      case RouteNames.sessionExpired:
        return MaterialPageRoute(builder: (_) => const SessionExpiredScreen());
      case RouteNames.deviceManagement:
        return MaterialPageRoute(
          builder: (_) => const DeviceManagementScreen(),
        );
      case RouteNames.accountReactivation:
        return MaterialPageRoute(
          builder: (_) => const AccountReactivationScreen(),
        );

      // New Routes - Dashboard
      case RouteNames.actionCenter:
        return MaterialPageRoute(builder: (_) => const ActionCenterScreen());
      case RouteNames.missedLeads:
        return MaterialPageRoute(builder: (_) => const MissedLeadsScreen());
      case RouteNames.leadSLACountdown:
        return MaterialPageRoute(
          builder: (_) => const LeadSLACountdownScreen(),
        );
      case RouteNames.performanceAlerts:
        return MaterialPageRoute(
          builder: (_) => const PerformanceAlertsScreen(),
        );
      case RouteNames.subscriptionExpiryWarning:
        return MaterialPageRoute(
          builder: (_) => const SubscriptionExpiryWarningScreen(),
        );

      // New Routes - Business Profile
      case RouteNames.trustScore:
        return MaterialPageRoute(builder: (_) => const TrustScoreScreen());
      case RouteNames.profileRanking:
        return MaterialPageRoute(builder: (_) => const ProfileRankingScreen());

      // New Routes - Product Management
      case RouteNames.bulkUpload:
        return MaterialPageRoute(builder: (_) => const BulkUploadScreen());
      case RouteNames.bulkPriceUpdate:
        return MaterialPageRoute(builder: (_) => const BulkPriceUpdateScreen());
      case RouteNames.productQuality:
        return MaterialPageRoute(builder: (_) => const ProductQualityScreen());
      case RouteNames.catalogHealth:
        return MaterialPageRoute(builder: (_) => const CatalogHealthScreen());
      case RouteNames.productVisibility:
        return MaterialPageRoute(
          builder: (_) => const ProductVisibilityScreen(),
        );
      case RouteNames.seasonalAvailability:
        return MaterialPageRoute(
          builder: (_) => const SeasonalAvailabilityScreen(),
        );

      // New Routes - Leads & Enquiries
      case RouteNames.leadAssignmentRules:
        return MaterialPageRoute(
          builder: (_) => const LeadAssignmentRulesScreen(),
        );
      case RouteNames.leadSLAConfig:
        return MaterialPageRoute(builder: (_) => const LeadSLAConfigScreen());
      case RouteNames.leadNotes:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (_) => LeadNotesScreen(
            leadId: args['leadId'] ?? '',
            buyerName: args['buyerName'] ?? 'Buyer',
          ),
        );
      case RouteNames.lostLeadAnalysis:
        return MaterialPageRoute(
          builder: (_) => const LostLeadAnalysisScreen(),
        );
      case RouteNames.leadFollowupReminder:
        return MaterialPageRoute(
          builder: (_) => const LeadFollowupReminderScreen(),
        );

      // New Routes - Chat & Communication
      case RouteNames.chatSLAIndicator:
        return MaterialPageRoute(
          builder: (_) => const ChatSLAIndicatorScreen(),
        );
      case RouteNames.businessHours:
        return MaterialPageRoute(builder: (_) => const BusinessHoursScreen());
      case RouteNames.chatAnalytics:
        return MaterialPageRoute(builder: (_) => const ChatAnalyticsScreen());
      case RouteNames.voiceNote:
        return MaterialPageRoute(builder: (_) => const VoiceNoteScreen());

      // New Routes - Payments & Finance
      case RouteNames.walletBalance:
        return MaterialPageRoute(builder: (_) => const WalletBalanceScreen());
      case RouteNames.refundAdjustment:
        return MaterialPageRoute(
          builder: (_) => const RefundAdjustmentScreen(),
        );
      case RouteNames.paymentFailureRecovery:
        return MaterialPageRoute(
          builder: (_) => const PaymentFailureRecoveryScreen(),
        );

      // New Routes - Analytics & Reports
      case RouteNames.downloadReports:
        return MaterialPageRoute(builder: (_) => const DownloadReportsScreen());
      case RouteNames.businessHealthReport:
        return MaterialPageRoute(
          builder: (_) => const BusinessHealthReportScreen(),
        );
      case RouteNames.categoryBenchmark:
        return MaterialPageRoute(
          builder: (_) => const CategoryBenchmarkScreen(),
        );
      case RouteNames.forecasting:
        return MaterialPageRoute(builder: (_) => const ForecastingScreen());

      // New Routes - Notifications
      case RouteNames.notificationPreferences:
        return MaterialPageRoute(
          builder: (_) => const NotificationPreferencesScreen(),
        );
      case RouteNames.silentHours:
        return MaterialPageRoute(builder: (_) => const SilentHoursScreen());

      // New Routes - Legal & Compliance
      case RouteNames.termsHistory:
        return MaterialPageRoute(builder: (_) => const TermsHistoryScreen());
      case RouteNames.gdprCompliance:
        return MaterialPageRoute(builder: (_) => const GDPRComplianceScreen());
      case RouteNames.policyViolation:
        return MaterialPageRoute(builder: (_) => const PolicyViolationScreen());

      // New Routes - System & Admin
      case RouteNames.featureRollout:
        return MaterialPageRoute(builder: (_) => const FeatureRolloutScreen());
      case RouteNames.maintenanceMode:
        return MaterialPageRoute(builder: (_) => const MaintenanceModeScreen());
      case RouteNames.accountSuspension:
        return MaterialPageRoute(
          builder: (_) => const AccountSuspensionScreen(),
        );

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text('Error')),
          body: const Center(child: Text('Screen not found!')),
        );
      },
    );
  }
}
