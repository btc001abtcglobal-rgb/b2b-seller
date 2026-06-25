import '../../../data/models/order/order_model.dart';

abstract class OrderRepository {
  Future<List<OrderModel>> getSellerOrders();
  Future<OrderModel> getOrderById(String id);
  Future<void> updateOrderStatus(String id, String status);
}
