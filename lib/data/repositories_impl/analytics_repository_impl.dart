import '/core/errors/exceptions.dart';
import '/core/errors/failure.dart';
import '/data/datasources/analytics_remote_ds.dart';
import '/domain/entities/analytics/dashboard_summary.dart';
import '/domain/repositories/analytics_repository.dart';

class AnalyticsRepositoryImpl implements AnalyticsRepository {
  final AnalyticsRemoteDataSource remoteDataSource;

  AnalyticsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    try {
      final model = await remoteDataSource.getDashboardSummary();
      return DashboardSummary(
        totalRevenue: model.totalRevenue,
        totalOrders: model.totalOrders,
        totalLeads: model.totalLeads,
        profileViews: model.profileViews,
        revenueGrowth: model.revenueGrowth,
      );
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }
}
