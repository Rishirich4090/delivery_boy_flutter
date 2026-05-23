import 'package:flutter/material.dart';
import 'package:delivery_boy_flutter/core/constants/app_colors.dart';
import 'package:delivery_boy_flutter/core/widgets/app_button.dart';
import 'package:delivery_boy_flutter/core/widgets/app_card.dart';
import 'package:delivery_boy_flutter/core/widgets/status_badge.dart';
import 'package:delivery_boy_flutter/core/data/mock_data.dart';
import 'package:delivery_boy_flutter/features/orders/data/models/order_model.dart';
import 'package:delivery_boy_flutter/features/orders/data/models/order_status.dart';

class OrderDetailScreen extends StatefulWidget {
  final String orderId;
  const OrderDetailScreen({super.key, required this.orderId});

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  late OrderModel _order;

  @override
  void initState() {
    super.initState();
    _order = MockData.recentOrders.firstWhere(
      (o) => o.id == widget.orderId,
      orElse: () => MockData.recentOrders.first,
    );
  }

  OrderStatus get _nextStatus {
    return switch (_order.status) {
      OrderStatus.pending => OrderStatus.accepted,
      OrderStatus.accepted => OrderStatus.reachedStore,
      OrderStatus.reachedStore => OrderStatus.pickedUp,
      OrderStatus.pickedUp => OrderStatus.onTheWay,
      OrderStatus.onTheWay => OrderStatus.delivered,
      _ => _order.status,
    };
  }

  String get _actionLabel {
    return switch (_order.status) {
      OrderStatus.pending => 'Accept Order',
      OrderStatus.accepted => 'Mark Reached Store',
      OrderStatus.reachedStore => 'Pick Up Order',
      OrderStatus.pickedUp => 'Start Delivery',
      OrderStatus.onTheWay => 'Confirm Delivery',
      _ => '',
    };
  }

  void _updateStatus() {
    if (_order.status == OrderStatus.delivered ||
        _order.status == OrderStatus.cancelled) {
      return;
    }
    setState(() {
      _order = _order.copyWith(status: _nextStatus);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isComplete = _order.status == OrderStatus.delivered ||
        _order.status == OrderStatus.cancelled;

    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      appBar: AppBar(
        title: Text(
          '#${_order.id}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: StatusBadge(status: _order.status.apiValue)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Stepper
            AppCard(
              child: _buildStatusStepper(),
            ),
            const SizedBox(height: 14),
            // Customer Info
            AppCard(
              child: _buildCustomerInfo(),
            ),
            const SizedBox(height: 14),
            // Order Items
            AppCard(
              child: _buildOrderItems(),
            ),
            const SizedBox(height: 14),
            // Payment Summary
            AppCard(
              child: _buildPaymentSummary(),
            ),
            const SizedBox(height: 24),
            // Action Button
            if (!isComplete)
              AppButton(
                text: _actionLabel,
                onPressed: _updateStatus,
                icon: Icons.check_circle_outline_rounded,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusStepper() {
    final steps = [
      (OrderStatus.accepted, 'Order Accepted', Icons.check_circle_outline_rounded),
      (OrderStatus.reachedStore, 'Reached Store', Icons.store_rounded),
      (OrderStatus.pickedUp, 'Picked Up', Icons.shopping_bag_outlined),
      (OrderStatus.onTheWay, 'On the Way', Icons.delivery_dining_rounded),
      (OrderStatus.delivered, 'Delivered', Icons.home_rounded),
    ];

    final currentIndex = steps.indexWhere((s) => s.$1 == _order.status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Order Status',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        ...steps.asMap().entries.map((entry) {
          final index = entry.key;
          final step = entry.value;
          final isDone = index <= currentIndex;
          final isLast = index == steps.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isDone ? AppColors.primary : AppColors.bgSecondary,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isDone ? AppColors.primary : AppColors.border,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      isDone ? Icons.check_rounded : step.$3,
                      size: 16,
                      color: isDone ? Colors.white : AppColors.textMuted,
                    ),
                  ),
                  if (!isLast)
                    Container(
                      width: 2,
                      height: 32,
                      color: isDone ? AppColors.primary.withValues(alpha: 0.3) : AppColors.border,
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  step.$2,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isDone ? FontWeight.w600 : FontWeight.w400,
                    color: isDone ? AppColors.textPrimary : AppColors.textMuted,
                  ),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  Widget _buildCustomerInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Customer Details',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        _infoRow(Icons.person_outline_rounded, 'Name', _order.customerName),
        const SizedBox(height: 10),
        _infoRow(Icons.phone_outlined, 'Phone', _order.customerPhone),
        const SizedBox(height: 10),
        _infoRow(Icons.location_on_outlined, 'Address', _order.customerAddress),
        const Divider(height: 24),
        _infoRow(Icons.store_rounded, 'Store', _order.storeName),
        const SizedBox(height: 10),
        _infoRow(Icons.place_outlined, 'Pickup', _order.storeAddress),
      ],
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: AppColors.textMuted),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrderItems() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Items (${_order.itemCount})',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        ..._order.items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        '${item.quantity}x',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    '₹${item.total.toInt()}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildPaymentSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Payment Summary',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),
        _summaryRow('Subtotal', '₹${_order.totalAmount.toInt()}'),
        const SizedBox(height: 8),
        _summaryRow('Delivery Fee', '₹${_order.deliveryFee.toInt()}'),
        if (_order.tip > 0) ...[
          const SizedBox(height: 8),
          _summaryRow('Tip', '₹${_order.tip.toInt()}',
              color: AppColors.success),
        ],
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Divider(),
        ),
        _summaryRow(
          'Grand Total',
          '₹${_order.grandTotal.toInt()}',
          isBold: true,
          color: AppColors.primary,
        ),
      ],
    );
  }

  Widget _summaryRow(String label, String value,
      {bool isBold = false, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            color: isBold ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            color: color ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
