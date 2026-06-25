import 'dart:io';
import 'package:dio/dio.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/api_config.dart';
import '../models/verification/verification_model.dart';

abstract class VerificationRemoteDataSource {
  Future<VerificationStatusModel> getVerificationStatus();
  Future<bool> uploadDocument(String type, File file);
}

class VerificationRemoteDataSourceImpl implements VerificationRemoteDataSource {
  final Dio dioClient;

  VerificationRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<VerificationStatusModel> getVerificationStatus() async {
    try {
      final response = await dioClient.get(ApiConfig.verificationStatus);
      if (response.statusCode == 200) {
        return VerificationStatusModel.fromJson(response.data);
      } else {
        throw ServerException(message: 'Failed to fetch verification status');
      }
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<bool> uploadDocument(String type, File file) async {
    try {
      final formData = FormData.fromMap({
        'type': type,
        'document': await MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        ),
      });

      final response = await dioClient.post(
        ApiConfig.uploadVerificationDoc,
        data: formData,
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
