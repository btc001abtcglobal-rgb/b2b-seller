import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/lead/lead_model.dart';

abstract class LeadRemoteDataSource {
  Future<List<LeadModel>> getLeads({
    String? status,
    String? priority,
    String? search,
    bool? isBlocked,
  });
  Future<LeadModel> getLeadById(String id);
  Future<void> createLead(Map<String, dynamic> leadData);
  Future<void> logCall(String id, Map<String, dynamic> callData);

  Future<void> updateLeadStatus(String id, String status, {String? notes});
  Future<void> blockBuyer(String id, String reason);
  Future<void> unblockBuyer(String id);
  Future<void> reportBuyer(String id, String reason, String category);
  Future<Map<String, dynamic>> getLeadStatistics();
  Future<List<Map<String, dynamic>>> getLeadHistory(String id);
}

class LeadRemoteDataSourceImpl implements LeadRemoteDataSource {
  final DioClient dioClient;

  LeadRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<LeadModel>> getLeads({
    String? status,
    String? priority,
    String? search,
    bool? isBlocked,
  }) async {
    try {
      final queryParams = {
        if (status != null) 'status': status,
        if (priority != null) 'priority': priority,
        if (search != null) 'search': search,
        if (isBlocked != null) 'is_blocked': isBlocked,
      };
      final response = await dioClient.get(
        ApiConfig.leadsList,
        queryParameters: queryParams,
      );
      if (response.statusCode == 200) {
        final dynamic responseData = response.data;
        final List data;
        if (responseData is List) {
          data = responseData;
        } else if (responseData is Map && responseData['items'] != null) {
          data = responseData['items'];
        } else if (responseData is Map && responseData['data'] != null) {
          data = responseData['data'];
        } else {
          data = [];
        }
        return data.map((json) => LeadModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch leads');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to fetch leads'));
    }
  }

  @override
  Future<LeadModel> getLeadById(String id) async {
    try {
      final response = await dioClient.get(ApiConfig.leadById(id));
      if (response.statusCode == 200) {
        return LeadModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to fetch lead details');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch lead details'),
      );
    }
  }

  @override
  Future<void> createLead(Map<String, dynamic> leadData) async {
    try {
      final response = await dioClient.post(
        ApiConfig.leadsList,
        data: leadData,
      );
      if (response.statusCode != 201) {
        throw ServerException(message: 'Failed to create lead');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to create lead'));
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
  Future<void> updateLeadStatus(
    String id,
    String status, {
    String? notes,
  }) async {
    try {
      final response = await dioClient.patch(
        ApiConfig.updateLeadStatus(id),
        data: {'status': status, if (notes != null) 'notes': notes},
      );
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to update lead status');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update lead status'),
      );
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

  @override
  Future<void> unblockBuyer(String id) async {
    try {
      final response = await dioClient.post(ApiConfig.unblockBuyer(id));
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to unblock buyer');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to unblock buyer'),
      );
    }
  }

  @override
  Future<void> reportBuyer(String id, String reason, String category) async {
    try {
      final response = await dioClient.post(
        ApiConfig.reportBuyer(id),
        data: {'reason': reason, 'category': category},
      );
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to report buyer');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to report buyer'));
    }
  }

  @override
  Future<Map<String, dynamic>> getLeadStatistics() async {
    try {
      final response = await dioClient.get(ApiConfig.leadStats);
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw ServerException(message: 'Failed to fetch lead statistics');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch lead statistics'),
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getLeadHistory(String id) async {
    try {
      final response = await dioClient.get(ApiConfig.leadHistory(id));
      if (response.statusCode == 200) {
        if (response.data is Map && response.data['interactions'] is List) {
          return List<Map<String, dynamic>>.from(response.data['interactions']);
        }
        return [];
      } else {
        throw ServerException(message: 'Failed to fetch lead history');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch lead history'),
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
