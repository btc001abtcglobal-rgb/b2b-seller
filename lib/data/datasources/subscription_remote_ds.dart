import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/subscription/subscription_model.dart';

abstract class SubscriptionRemoteDataSource {
  Future<List<SubscriptionPlanModel>> getPlans();
  Future<UserSubscriptionModel> getCurrentSubscription();
  Future<String> upgradeSubscription(String planId);
  Future<List<InvoiceModel>> getInvoices();
}

class SubscriptionRemoteDataSourceImpl implements SubscriptionRemoteDataSource {
  final DioClient dioClient;

  SubscriptionRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<SubscriptionPlanModel>> getPlans() async {
    try {
      final response = await dioClient.get(ApiConfig.subscriptionPlans);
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
        return data
            .map((json) => SubscriptionPlanModel.fromJson(json))
            .toList();
      } else {
        throw ServerException(message: 'Failed to fetch plans');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to fetch plans'));
    }
  }

  @override
  Future<UserSubscriptionModel> getCurrentSubscription() async {
    try {
      final response = await dioClient.get(ApiConfig.currentSubscription);
      if (response.statusCode == 200) {
        return UserSubscriptionModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to fetch current subscription');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch current subscription'),
      );
    }
  }

  @override
  Future<String> upgradeSubscription(String planId) async {
    try {
      final response = await dioClient.post(
        ApiConfig.upgradeSubscription,
        data: {'plan_id': planId},
      );
      if (response.statusCode == 200) {
        return response.data['payment_link'] ?? '';
      } else {
        throw ServerException(message: 'Failed to upgrade subscription');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to upgrade subscription'),
      );
    }
  }

  @override
  Future<List<InvoiceModel>> getInvoices() async {
    try {
      final response = await dioClient.get(ApiConfig.invoices);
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
        return data.map((json) => InvoiceModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch invoices');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch invoices'),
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
