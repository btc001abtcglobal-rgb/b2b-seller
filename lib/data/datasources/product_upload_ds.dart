import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import '../../core/errors/exceptions.dart';
import '../../core/network/dio_client.dart';

abstract class ProductUploadDataSource {
  Future<String> uploadImage(String filePath);
  Future<String> uploadVideo(String filePath);
}

class ProductUploadDataSourceImpl implements ProductUploadDataSource {
  final DioClient dioClient;

  ProductUploadDataSourceImpl({required this.dioClient});

  @override
  Future<String> uploadImage(String filePath) async {
    try {
      final fileName = filePath.split('/').last;

      // Determine content type based on file extension
      String contentType = 'image/jpeg';
      if (fileName.toLowerCase().endsWith('.png')) {
        contentType = 'image/png';
      } else if (fileName.toLowerCase().endsWith('.webp')) {
        contentType = 'image/webp';
      }

      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          filename: fileName,
          contentType: MediaType.parse(contentType),
        ),
      });

      final response = await dioClient.post(
        '/products/upload/image',
        data: formData,
      );

      if (response.statusCode == 200) {
        // API returns: {file_url: "...", file_name: "...", file_size: ..., uploaded_at: "..."}
        final data = response.data;
        if (data is Map<String, dynamic> && data['file_url'] != null) {
          return data['file_url'] as String;
        } else {
          throw ServerException(message: 'Invalid response format');
        }
      } else {
        throw ServerException(message: 'Failed to upload image');
      }
    } on DioException catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to upload image'));
    } catch (e) {
      throw ServerException(message: 'Failed to upload image: $e');
    }
  }

  @override
  Future<String> uploadVideo(String filePath) async {
    try {
      final fileName = filePath.split('/').last;

      // Determine content type based on file extension
      String contentType = 'video/mp4';
      if (fileName.toLowerCase().endsWith('.webm')) {
        contentType = 'video/webm';
      } else if (fileName.toLowerCase().endsWith('.ogg')) {
        contentType = 'video/ogg';
      }

      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          filename: fileName,
          contentType: MediaType.parse(contentType),
        ),
      });

      final response = await dioClient.post(
        '/products/upload/video',
        data: formData,
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic> && data['file_url'] != null) {
          return data['file_url'] as String;
        } else {
          throw ServerException(message: 'Invalid response format');
        }
      } else {
        throw ServerException(message: 'Failed to upload video');
      }
    } on DioException catch (e) {
      throw ServerException(message: _handleError(e, 'Failed to upload video'));
    } catch (e) {
      throw ServerException(message: 'Failed to upload video: $e');
    }
  }

  String _handleError(DioException e, String defaultMessage) {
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
}
