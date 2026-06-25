import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../../data/models/order/order_model.dart';
import '../providers/order_provider.dart';

class OrderDetailScreen extends StatefulWidget {
  final OrderModel order;

  const OrderDetailScreen({super.key, required this.order});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  String _formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy • hh:mm a').format(date);
  }

  String _formatCurrency(double amount) {
    return '₹${amount.toStringAsFixed(2)}';
  }

  Future<void> _updateOrderStatus(String newStatus) async {
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Update Order Status?'),
        content: Text(
          'Are you sure you want to update this order status to "${newStatus[0].toUpperCase()}${newStatus.substring(1)}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final success = await context.read<OrderViewModel>().updateStatus(
        widget.order.id,
        newStatus,
      );

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Order status updated successfully'),
              backgroundColor: Colors.green,
            ),
          );
          // Refresh the order details
          await context.read<OrderViewModel>().fetchOrderById(widget.order.id);
        } else {
          final error = context.read<OrderViewModel>().error;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error ?? 'Failed to update order status'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _shareOrder() {
    final text =
        '''
Order Details

Order ID: ${widget.order.orderId ?? widget.order.id}
Date: ${_formatDate(widget.order.createdAt)}
Status: ${widget.order.status}

Buyer: ${widget.order.buyerName}
${widget.order.buyerPhone != null ? 'Phone: ${widget.order.buyerPhone}' : ''}

Items:
${widget.order.items.map((item) => '- ${item.productName} x${item.quantity} @ ${_formatCurrency(item.price)}').join('\n')}

Total Amount: ${_formatCurrency(widget.order.totalAmount)}
''';
    // ignore: deprecated_member_use
    Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Order Details',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: AppColors.textPrimary),
            onPressed: _shareOrder,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Consumer<OrderViewModel>(
        builder: (context, orderVm, child) {
          // Use current order from ViewModel if available, otherwise use widget.order
          final order = orderVm.currentOrder ?? widget.order;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status Header
                _buildStatusHeader(order),

                const SizedBox(height: 16),

                // Order Info Card
                _buildOrderInfoCard(order),

                const SizedBox(height: 16),

                // Buyer Info Card
                _buildBuyerInfoCard(order),

                const SizedBox(height: 16),

                // Items List
                _buildItemsList(order),

                const SizedBox(height: 16),

                // Payment Summary
                _buildPaymentSummary(order),

                const SizedBox(height: 16),

                // Shipping Info (if available)
                if (order.trackingNumber != null ||
                    order.shippingProvider != null)
                  _buildShippingInfo(order),

                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomActions(),
    );
  }

  Widget _buildStatusHeader(OrderModel order) {
    Color bgColor;
    Color textColor;
    IconData icon;

    switch (order.status.toLowerCase()) {
      case 'pending':
        bgColor = Colors.orange;
        textColor = Colors.white;
        icon = Icons.pending_outlined;
        break;
      case 'confirmed':
        bgColor = Colors.blue;
        textColor = Colors.white;
        icon = Icons.check_circle_outline;
        break;
      case 'processing':
        bgColor = Colors.purple;
        textColor = Colors.white;
        icon = Icons.autorenew;
        break;
      case 'shipped':
        bgColor = Colors.indigo;
        textColor = Colors.white;
        icon = Icons.local_shipping_outlined;
        break;
      case 'delivered':
        bgColor = Colors.green;
        textColor = Colors.white;
        icon = Icons.done_all;
        break;
      case 'cancelled':
        bgColor = Colors.red;
        textColor = Colors.white;
        icon = Icons.cancel_outlined;
        break;
      default:
        bgColor = Colors.grey;
        textColor = Colors.white;
        icon = Icons.info_outline;
    }

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [bgColor, bgColor.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: bgColor.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 48, color: textColor),
          const SizedBox(height: 12),
          Text(
            order.status[0].toUpperCase() + order.status.substring(1),
            style: TextStyle(
              color: textColor,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            order.orderId ?? 'Order #${order.id.substring(0, 8)}',
            style: TextStyle(
              color: textColor.withValues(alpha: 0.9),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderInfoCard(OrderModel order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Information',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          _buildInfoRow(
            Icons.calendar_today,
            'Order Date',
            _formatDate(order.createdAt),
          ),
          if (order.expectedDeliveryDate != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow(
              Icons.local_shipping_outlined,
              'Expected Delivery',
              DateFormat('MMM dd, yyyy').format(order.expectedDeliveryDate!),
            ),
          ],
          if (order.paymentMethod != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow(
              Icons.payment,
              'Payment Method',
              order.paymentMethod!,
            ),
          ],
          if (order.paymentStatus != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow(
              Icons.account_balance_wallet,
              'Payment Status',
              order.paymentStatus![0].toUpperCase() +
                  order.paymentStatus!.substring(1),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBuyerInfoCard(OrderModel order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Buyer Information',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          _buildInfoRow(Icons.person_outline, 'Name', order.buyerName),
          if (order.buyerPhone != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow(Icons.phone_outlined, 'Phone', order.buyerPhone!),
          ],
          if (order.buyerEmail != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow(Icons.email_outlined, 'Email', order.buyerEmail!),
          ],
          if (order.buyerAddress != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow(
              Icons.location_on_outlined,
              'Address',
              order.buyerAddress!,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildItemsList(OrderModel order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Items',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          ...order.items.map((item) => _buildItemCard(item)),
        ],
      ),
    );
  }

  Widget _buildItemCard(OrderItemModel item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              color: AppColors.primary,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      'Qty: ${item.quantity}',
                      style: TextStyle(
                        color: AppColors.textTertiary,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (item.sku != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        '• SKU: ${item.sku}',
                        style: TextStyle(
                          color: AppColors.textTertiary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatCurrency(item.price),
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                'per unit',
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummary(OrderModel order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Summary',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          _buildSummaryRow('Subtotal', _formatCurrency(order.subtotal)),
          if (order.taxAmount != null) ...[
            const SizedBox(height: 8),
            _buildSummaryRow('Tax', _formatCurrency(order.taxAmount!)),
          ],
          if (order.shippingAmount != null) ...[
            const SizedBox(height: 8),
            _buildSummaryRow(
              'Shipping',
              _formatCurrency(order.shippingAmount!),
            ),
          ],
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              Text(
                _formatCurrency(order.totalAmount),
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShippingInfo(OrderModel order) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Shipping Information',
            style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 16),
          if (order.shippingProvider != null)
            _buildInfoRow(
              Icons.local_shipping_outlined,
              'Courier',
              order.shippingProvider!,
            ),
          if (order.trackingNumber != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow(
              Icons.qr_code,
              'Tracking Number',
              order.trackingNumber!,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: AppColors.textTertiary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16,
        12,
        16,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          if (widget.order.canConfirm) ...[
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _updateOrderStatus('confirmed'),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Confirm Order'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ] else if (widget.order.canProcess) ...[
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _updateOrderStatus('processing'),
                icon: const Icon(Icons.autorenew),
                label: const Text('Start Processing'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ] else if (widget.order.canShip) ...[
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _updateOrderStatus('shipped'),
                icon: const Icon(Icons.local_shipping_outlined),
                label: const Text('Mark as Shipped'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ] else if (widget.order.canDeliver) ...[
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _updateOrderStatus('delivered'),
                icon: const Icon(Icons.done_all),
                label: const Text('Mark as Delivered'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ] else ...[
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _shareOrder,
                icon: const Icon(Icons.share),
                label: const Text('Share Order'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
          if (widget.order.canCancel) ...[
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: () => _updateOrderStatus('cancelled'),
              icon: const Icon(Icons.cancel_outlined),
              label: const Text('Cancel'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red, width: 2),
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 20,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
