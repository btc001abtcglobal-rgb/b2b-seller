import '../../core/errors/exceptions.dart';
import '../../core/errors/failure.dart';
import '../../domain/entities/business_entity.dart';
import '../../domain/repositories/business_repository.dart';
import '../datasources/business_remote_ds.dart';

class BusinessRepositoryImpl implements BusinessRepository {
  final BusinessRemoteDataSource remoteDataSource;

  BusinessRepositoryImpl({required this.remoteDataSource});

  @override
  Future<BusinessEntity> getProfile() async {
    try {
      return await remoteDataSource.getProfile();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> updateBasicProfile(Map<String, dynamic> data) async {
    try {
      await remoteDataSource.updateBasicProfile(data);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> updateContactInfo(Map<String, dynamic> data) async {
    try {
      await remoteDataSource.updateContactInfo(data);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<String> uploadLogo(String filePath) async {
    try {
      return await remoteDataSource.uploadLogo(filePath);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<String> uploadBanner(String filePath) async {
    try {
      return await remoteDataSource.uploadBanner(filePath);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }
}
