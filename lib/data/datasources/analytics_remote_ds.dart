import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/analytics/dashboard_summary_model.dart';

abstract class AnalyticsRemoteDataSource {
  Future<DashboardSummaryModel> getDashboardSummary();
}

class AnalyticsRemoteDataSourceImpl implements AnalyticsRemoteDataSource {
  final DioClient dioClient;

  AnalyticsRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<DashboardSummaryModel> getDashboardSummary() async {
    try {
      final response = await dioClient.get(ApiConfig.dashboardSummary);
      if (response.statusCode == 200) {
        return DashboardSummaryModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to fetch dashboard summary');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch dashboard summary'),
      );
    }
  }

  String _handleError(dynamic e, String defaultMessage) {
    if (e is DioException) {
      if (e.response?.data != null) {
        final data = e.response!.data;
        if (data is Map<String, dynamic>) {
          if (data['detail'] != null) {
            final detail = data['detail'];
            if (detail is List && detail.isNotEmpty) {
              return detail[0]['msg'] ?? defaultMessage;
            } else if (detail is String) {
              return detail;
            }
          }
          return data['message'] ??
              data['error'] ??
              data['detail']?.toString() ??
              defaultMessage;
        }
      }
      return e.message ?? defaultMessage;
    }
    return e.toString();
  }
}
