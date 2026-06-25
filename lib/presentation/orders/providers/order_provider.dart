import 'package:flutter/material.dart';
import '../../../core/errors/failure.dart';
import '../../../data/models/order/order_model.dart';
import '../../../domain/repositories/order_repository.dart';

class OrderViewModel extends ChangeNotifier {
  final OrderRepository _orderRepository;

  OrderViewModel({required OrderRepository orderRepository})
    : _orderRepository = orderRepository;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<OrderModel> _orders = [];
  List<OrderModel> get orders => _orders;

  OrderModel? _currentOrder;
  OrderModel? get currentOrder => _currentOrder;

  void _setLoading(bool value) {
    _isLoading = value;
    if (value) _error = null;
    notifyListeners();
  }

  void _setError(String message) {
    _error = message;
    _isLoading = false;
    notifyListeners();
  }

  /// Fetch all orders for the seller
  Future<void> fetchOrders() async {
    _setLoading(true);
    try {
      _orders = await _orderRepository.getSellerOrders();
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  /// Fetch a specific order by ID
  Future<void> fetchOrderById(String id) async {
    _setLoading(true);
    try {
      _currentOrder = await _orderRepository.getOrderById(id);
      _setLoading(false);
    } on Failure catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError(e.toString());
    }
  }

  /// Update order status
  Future<bool> updateStatus(String id, String status) async {
    _setLoading(true);
    try {
      await _orderRepository.updateOrderStatus(id, status);

      // Update local order if it's the current one
      if (_currentOrder?.id == id) {
        _currentOrder = OrderModel(
          id: _currentOrder!.id,
          orderId: _currentOrder!.orderId,
          buyerId: _currentOrder!.buyerId,
          buyerName: _currentOrder!.buyerName,
          buyerEmail: _currentOrder!.buyerEmail,
          buyerPhone: _currentOrder!.buyerPhone,
          buyerAddress: _currentOrder!.buyerAddress,
          totalAmount: _currentOrder!.totalAmount,
          taxAmount: _currentOrder!.taxAmount,
          shippingAmount: _currentOrder!.shippingAmount,
          status: status,
          paymentStatus: _currentOrder!.paymentStatus,
          paymentMethod: _currentOrder!.paymentMethod,
          createdAt: _currentOrder!.createdAt,
          updatedAt: DateTime.now(),
          expectedDeliveryDate: _currentOrder!.expectedDeliveryDate,
          trackingNumber: _currentOrder!.trackingNumber,
          shippingProvider: _currentOrder!.shippingProvider,
          notes: _currentOrder!.notes,
          items: _currentOrder!.items,
        );
      }

      // Refresh orders list
      await fetchOrders();
      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  /// Update tracking information
  Future<bool> updateTracking({
    required String orderId,
    required String trackingNumber,
    required String shippingProvider,
  }) async {
    _setLoading(true);
    try {
      // This would call a specific API endpoint for updating tracking
      // For now, we'll update the status to shipped
      await updateStatus(orderId, 'shipped');

      // In a real implementation, you'd have a separate endpoint:
      // await _orderRepository.updateTracking(orderId, trackingNumber, shippingProvider);

      _setLoading(false);
      return true;
    } on Failure catch (e) {
      _setError(e.message);
      return false;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  /// Get orders by status
  List<OrderModel> getOrdersByStatus(String status) {
    if (status == 'all') return _orders;
    return _orders.where((order) => order.status == status).toList();
  }

  /// Get order statistics
  Map<String, int> getOrderStats() {
    return {
      'total': _orders.length,
      'pending': _orders.where((o) => o.isPending).length,
      'confirmed': _orders.where((o) => o.isConfirmed).length,
      'processing': _orders.where((o) => o.isProcessing).length,
      'shipped': _orders.where((o) => o.isShipped).length,
      'delivered': _orders.where((o) => o.isDelivered).length,
      'cancelled': _orders.where((o) => o.isCancelled).length,
    };
  }

  /// Get total revenue
  double getTotalRevenue() {
    return _orders
        .where((o) => o.isDelivered)
        .fold(0, (sum, order) => sum + order.totalAmount);
  }

  /// Get pending revenue
  double getPendingRevenue() {
    return _orders
        .where((o) => !o.isDelivered && !o.isCancelled)
        .fold(0, (sum, order) => sum + order.totalAmount);
  }

  /// Clear current order
  void clearCurrentOrder() {
    _currentOrder = null;
    notifyListeners();
  }
}
