import 'package:flutter/material.dart';
import '../../../core/errors/failure.dart';
import '../../../data/models/subscription/subscription_model.dart';
import '../../../domain/repositories/subscription_repository.dart';

class SubscriptionViewModel extends ChangeNotifier {
  final SubscriptionRepository _subscriptionRepository;

  SubscriptionViewModel({
    required SubscriptionRepository subscriptionRepository,
  }) : _subscriptionRepository = subscriptionRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<SubscriptionPlanModel> _plans = [];
  List<SubscriptionPlanModel> get plans => _plans;

  UserSubscriptionModel? _currentSubscription;
  UserSubscriptionModel? get currentSubscription => _currentSubscription;

  List<InvoiceModel> _invoices = [];
  List<InvoiceModel> get invoices => _invoices;

  void _setLoading(bool value) {
    _isLoading = value;
    if (value) _error = null;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchPlans() async {
    _setLoading(true);
    try {
      _plans = await _subscriptionRepository.getPlans();
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchCurrentSubscription() async {
    _setLoading(true);
    try {
      _currentSubscription = await _subscriptionRepository
          .getCurrentSubscription();
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<void> fetchInvoices() async {
    _setLoading(true);
    try {
      _invoices = await _subscriptionRepository.getInvoices();
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  Future<String?> upgradePlan(String planId) async {
    _setLoading(true);
    try {
      final paymentUrl = await _subscriptionRepository.upgradeSubscription(
        planId,
      );
      _setLoading(false);
      return paymentUrl;
    } on Failure catch (e) {
      _setError(e.message);
      return null;
    } catch (e) {
      _setError(e.toString());
      return null;
    }
  }
}
