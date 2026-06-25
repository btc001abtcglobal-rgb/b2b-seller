import '../../domain/repositories/subscription_repository.dart';
import '../datasources/subscription_remote_ds.dart';
import '../models/subscription/subscription_model.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failure.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource remoteDataSource;

  SubscriptionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<SubscriptionPlanModel>> getPlans() async {
    try {
      return await remoteDataSource.getPlans();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<UserSubscriptionModel> getCurrentSubscription() async {
    try {
      return await remoteDataSource.getCurrentSubscription();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<String> upgradeSubscription(String planId) async {
    try {
      return await remoteDataSource.upgradeSubscription(planId);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<List<InvoiceModel>> getInvoices() async {
    try {
      return await remoteDataSource.getInvoices();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
