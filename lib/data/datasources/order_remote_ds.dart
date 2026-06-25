import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/order/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<List<OrderModel>> getSellerOrders();
  Future<OrderModel> getOrderById(String id);
  Future<void> updateOrderStatus(String id, String status);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final DioClient dioClient;

  OrderRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<OrderModel>> getSellerOrders() async {
    try {
      final response = await dioClient.get(ApiConfig.sellerOrders);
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
        return data.map((json) => OrderModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch orders');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to fetch orders'));
    }
  }

  @override
  Future<OrderModel> getOrderById(String id) async {
    try {
      final response = await dioClient.get(ApiConfig.orderDetail(id));
      if (response.statusCode == 200) {
        final dynamic responseData = response.data;
        // Handle different response formats
        if (responseData is Map<String, dynamic>) {
          // If response has a 'data' field, use that
          if (responseData['data'] != null) {
            return OrderModel.fromJson(responseData['data']);
          }
          // Otherwise, use the response directly
          return OrderModel.fromJson(responseData);
        } else {
          throw ServerException(message: 'Invalid response format');
        }
      } else {
        throw ServerException(message: 'Failed to fetch order details');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch order details'),
      );
    }
  }

  @override
  Future<void> updateOrderStatus(String id, String status) async {
    try {
      // API uses query parameter, not request body
      final response = await dioClient.patch(
        '${ApiConfig.updateOrderStatus(id)}?status=$status',
      );
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to update order status');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update order status'),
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
