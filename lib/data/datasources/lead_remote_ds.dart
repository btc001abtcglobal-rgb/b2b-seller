import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/lead/lead_model.dart';

abstract class LeadRemoteDataSource {
  Future<List<LeadModel>> getLeads({String? status, String? priority});
  Future<void> logCall(String id, Map<String, dynamic> callData);
  Future<void> blockBuyer(String id, String reason);
}

class LeadRemoteDataSourceImpl implements LeadRemoteDataSource {
  final DioClient dioClient;

  LeadRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<LeadModel>> getLeads({String? status, String? priority}) async {
    try {
      final queryParams = {
        if (status != null) 'status': status,
        if (priority != null) 'priority': priority,
      };
      final response = await dioClient.get(
        ApiConfig.leadsList,
        queryParameters: queryParams,
      );
      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => LeadModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch leads');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to fetch leads'));
    }
  }

  @override
  Future<void> logCall(String id, Map<String, dynamic> callData) async {
    try {
      final response = await dioClient.post(
        ApiConfig.leadCall(id),
        data: callData,
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ServerException(message: 'Failed to log call');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to log call'));
    }
  }

  @override
  Future<void> blockBuyer(String id, String reason) async {
    try {
      final response = await dioClient.post(
        ApiConfig.blockBuyer(id),
        data: {'reason': reason},
      );
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to block buyer');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to block buyer'));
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
