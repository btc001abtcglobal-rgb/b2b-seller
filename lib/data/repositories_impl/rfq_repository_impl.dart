import '../../core/errors/exceptions.dart';
import '../../core/errors/failure.dart';
import '../datasources/rfq_remote_ds.dart';
import '../models/rfq/rfq_model.dart';
import '../../domain/entities/rfq/rfq.dart';
import '../../domain/repositories/rfq_repository.dart';

class RfqRepositoryImpl implements RfqRepository {
  final RfqRemoteDataSource remoteDataSource;

  RfqRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Rfq>> getRfqs() async {
    try {
      final models = await remoteDataSource.getRfqs();
      return models;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Rfq> getRfqById(String id) async {
    try {
      final model = await remoteDataSource.getRfqById(id);
      return model;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<Quote> submitQuote(String rfqId, Quote quote) async {
    try {
      final model = QuoteModel(
        rfqId: rfqId,
        pricePerUnit: quote.pricePerUnit,
        currency: quote.currency,
        validityDate: quote.validityDate,
        termsAndConditions: quote.termsAndConditions,
      );
      final result = await remoteDataSource.submitQuote(rfqId, model);
      return result;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }

  @override
  Future<List<Quote>> getQuotesForRfq(String rfqId) async {
    try {
      final models = await remoteDataSource.getQuotesForRfq(rfqId);
      return models;
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure('Unexpected error occurred');
    }
  }
}
