import '../entities/analytics/dashboard_summary.dart';

abstract class AnalyticsRepository {
  Future<DashboardSummary> getDashboardSummary();
}
