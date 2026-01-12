import 'package:flutter/material.dart';
import '../../../core/errors/failure.dart';
import '../../../domain/entities/analytics/dashboard_summary.dart';
import '../../../domain/repositories/analytics_repository.dart';

class AnalyticsViewModel extends ChangeNotifier {
  final AnalyticsRepository _analyticsRepository;

  AnalyticsViewModel({required AnalyticsRepository analyticsRepository})
    : _analyticsRepository = analyticsRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  DashboardSummary? _summary;
  DashboardSummary? get summary => _summary;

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

  Future<void> fetchDashboardSummary() async {
    _setLoading(true);
    try {
      _summary = await _analyticsRepository.getDashboardSummary();
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }
}
