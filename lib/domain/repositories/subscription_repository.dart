import '../../../data/models/subscription/subscription_model.dart';

abstract class SubscriptionRepository {
  Future<List<SubscriptionPlanModel>> getPlans();
  Future<UserSubscriptionModel> getCurrentSubscription();
  Future<String> upgradeSubscription(String planId);
  Future<List<InvoiceModel>> getInvoices();
}
