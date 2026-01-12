import '/core/errors/exceptions.dart';
import '/core/errors/failure.dart';
import '/data/datasources/lead_remote_ds.dart';
import '/data/models/lead/lead_model.dart';
import '/domain/entities/lead/lead.dart';
import '/domain/repositories/lead_repository.dart';

class LeadRepositoryImpl implements LeadRepository {
  final LeadRemoteDataSource remoteDataSource;

  LeadRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Lead>> getLeads({String? status, String? priority}) async {
    try {
      final models = await remoteDataSource.getLeads(
        status: status,
        priority: priority,
      );
      return models.map((m) => _toEntity(m)).toList();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> logCall(String id, Map<String, dynamic> callData) async {
    try {
      await remoteDataSource.logCall(id, callData);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> blockBuyer(String id, String reason) async {
    try {
      await remoteDataSource.blockBuyer(id, reason);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  Lead _toEntity(LeadModel model) {
    return Lead(
      id: model.id,
      buyerName: model.buyerName,
      requirement: model.requirement,
      status: model.status,
      priority: model.priority,
      createdAt: model.createdAt,
    );
  }
}
