import '../../domain/repositories/order_repository.dart';
import '../datasources/order_remote_ds.dart';
import '../models/order/order_model.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failure.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;

  OrderRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<OrderModel>> getSellerOrders() async {
    try {
      return await remoteDataSource.getSellerOrders();
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<OrderModel> getOrderById(String id) async {
    try {
      return await remoteDataSource.getOrderById(id);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  @override
  Future<void> updateOrderStatus(String id, String status) async {
    try {
      await remoteDataSource.updateOrderStatus(id, status);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }
}
