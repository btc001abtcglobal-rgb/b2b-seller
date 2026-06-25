import 'package:dio/dio.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/api_config.dart';
import '../../core/network/dio_client.dart';
import '../models/business/business_model.dart';

abstract class BusinessRemoteDataSource {
  Future<BusinessModel> getProfile();
  Future<void> updateBasicProfile(Map<String, dynamic> data);
  Future<void> updateContactInfo(Map<String, dynamic> data);
  Future<String> uploadLogo(String filePath);
  Future<String> uploadBanner(String filePath);
}

class BusinessRemoteDataSourceImpl implements BusinessRemoteDataSource {
  final DioClient dioClient;

  BusinessRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<BusinessModel> getProfile() async {
    try {
      final response = await dioClient.get(ApiConfig.getProfile);
      if (response.statusCode == 200) {
        return BusinessModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to fetch profile');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to fetch profile'),
      );
    }
  }

  @override
  Future<void> updateBasicProfile(Map<String, dynamic> data) async {
    try {
      final response = await dioClient.patch(
        ApiConfig.updateProfileBasic,
        data: data,
      );
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to update profile');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update profile'),
      );
    }
  }

  @override
  Future<void> updateContactInfo(Map<String, dynamic> data) async {
    try {
      final response = await dioClient.patch(
        ApiConfig.updateContact,
        data: data,
      );
      if (response.statusCode != 200) {
        throw ServerException(message: 'Failed to update contact info');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to update contact info'),
      );
    }
  }

  @override
  Future<String> uploadLogo(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
      });
      final response = await dioClient.post(
        ApiConfig.uploadLogo,
        data: formData,
      );
      if (response.statusCode == 200) {
        return response.data['file_url'] ?? response.data['url'] ?? '';
      } else {
        throw ServerException(message: 'Failed to upload logo');
      }
    } catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to upload logo'));
    }
  }

  @override
  Future<String> uploadBanner(String filePath) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath),
      });
      final response = await dioClient.post(
        ApiConfig.uploadBanner,
        data: formData,
      );
      if (response.statusCode == 200) {
        return response.data['file_url'] ?? response.data['url'] ?? '';
      } else {
        throw ServerException(message: 'Failed to upload banner');
      }
    } catch (e) {
      throw ServerException(
        message: _handleError(e, 'Failed to upload banner'),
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
