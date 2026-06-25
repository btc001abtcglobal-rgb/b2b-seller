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
  Future<List<Lead>> getLeads({
    String? status,
    String? priority,
    String? search,
    bool? isBlocked,
  }) async {
    try {
      final models = await remoteDataSource.getLeads(
        status: status,
        priority: priority,
        search: search,
        isBlocked: isBlocked,
      );
      return models.map((m) => _toEntity(m)).toList();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Lead> getLeadById(String id) async {
    try {
      final model = await remoteDataSource.getLeadById(id);
      return _toEntity(model);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> createLead(Map<String, dynamic> leadData) async {
    try {
      await remoteDataSource.createLead(leadData);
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
  Future<void> updateLeadStatus(
    String id,
    String status, {
    String? notes,
  }) async {
    try {
      await remoteDataSource.updateLeadStatus(id, status, notes: notes);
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

  @override
  Future<void> unblockBuyer(String id) async {
    try {
      await remoteDataSource.unblockBuyer(id);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<void> reportBuyer(String id, String reason, String category) async {
    try {
      await remoteDataSource.reportBuyer(id, reason, category);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Map<String, dynamic>> getLeadStatistics() async {
    try {
      return await remoteDataSource.getLeadStatistics();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getLeadHistory(String id) async {
    try {
      return await remoteDataSource.getLeadHistory(id);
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
      buyerEmail: model.buyerEmail,
      buyerPhone: model.buyerPhone,
      buyerCompany: model.buyerCompany,
      source: model.source,
      requirements: model.requirements,
      isBlocked: model.isBlocked,
      isReported: model.isReported,
      lastContactedAt: model.lastContactedAt,
      conversionValue: model.conversionValue,
    );
  }
}
