import 'package:delivery_boy_flutter/features/orders/data/models/order_status.dart';

class ActiveDelivery {
  final String orderId;
  final String customerName;
  final String pickupAddress;
  final String dropAddress;
  final OrderStatus status;
  final String estimatedTime;
  final double distance;

  const ActiveDelivery({
    required this.orderId,
    required this.customerName,
    required this.pickupAddress,
    required this.dropAddress,
    required this.status,
    required this.estimatedTime,
    required this.distance,
  });
}
