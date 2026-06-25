import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/rfq/rfq_model.dart';

abstract class RfqRemoteDataSource {
  Future<List<RfqModel>> getRfqs();
  Future<RfqModel> getRfqById(String id);
  Future<QuoteModel> submitQuote(String rfqId, QuoteModel quote);
  Future<List<QuoteModel>> getQuotesForRfq(String rfqId);
}

class RfqRemoteDataSourceImpl implements RfqRemoteDataSource {
  final DioClient dioClient;

  RfqRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<List<RfqModel>> getRfqs() async {
    try {
      final response = await dioClient.get(ApiConfig.rfqList);
      if (response.statusCode == 200) {
        // Assuming response is an array or wrapped in data/items
        final List data;
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map && response.data['items'] != null) {
          data = response.data['items'];
        } else if (response.data is Map && response.data['data'] != null) {
          data = response.data['data'];
        } else {
          data = [];
        }
        return data.map((json) => RfqModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch RFQs');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to fetch RFQs'));
    }
  }

  @override
  Future<RfqModel> getRfqById(String id) async {
    try {
      final response = await dioClient.get(ApiConfig.rfqById(id));
      if (response.statusCode == 200) {
        return RfqModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to fetch RFQ details');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch RFQ details'),
      );
    }
  }

  @override
  Future<QuoteModel> submitQuote(String rfqId, QuoteModel quote) async {
    try {
      final response = await dioClient.post(
        ApiConfig.submitQuote(rfqId),
        data: quote.toJson(),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return QuoteModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to submit quote');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to submit quote'));
    }
  }

  @override
  Future<List<QuoteModel>> getQuotesForRfq(String rfqId) async {
    try {
      final response = await dioClient.get(ApiConfig.submitQuote(rfqId));
      if (response.statusCode == 200) {
        final List data;
        if (response.data is List) {
          data = response.data;
        } else if (response.data is Map && response.data['items'] != null) {
          data = response.data['items'];
        } else if (response.data is Map && response.data['data'] != null) {
          data = response.data['data'];
        } else {
          data = [];
        }
        return data.map((json) => QuoteModel.fromJson(json)).toList();
      } else {
        throw ServerException(message: 'Failed to fetch quotes');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to fetch quotes'));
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
