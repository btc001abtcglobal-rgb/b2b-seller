import 'dart:io';
import '../../../core/errors/exceptions.dart';
import '../../domain/repositories/verification_repository.dart';
import '../datasources/verification_remote_ds.dart';
import '../models/verification/verification_model.dart';

class VerificationRepositoryImpl implements VerificationRepository {
  final VerificationRemoteDataSource remoteDataSource;

  VerificationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<VerificationStatusModel> getStatus() async {
    try {
      return await remoteDataSource.getVerificationStatus();
    } on ServerException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(
        message: 'An unexpected error occurred: ${e.toString()}',
      );
    }
  }

  @override
  Future<bool> uploadDoc(String type, File file) async {
    try {
      return await remoteDataSource.uploadDocument(type, file);
    } on ServerException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(
        message: 'Failed to upload document: ${e.toString()}',
      );
    }
  }
}
