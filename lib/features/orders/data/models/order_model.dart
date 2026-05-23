import 'package:delivery_boy_flutter/features/orders/data/models/order_status.dart';

class OrderItem {
  final String name;
  final int quantity;
  final double price;

  const OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
  });

  double get total => price * quantity;
}

class OrderModel {
  final String id;
  final String customerName;
  final String customerPhone;
  final String customerAddress;
  final String storeName;
  final String storeAddress;
  final List<OrderItem> items;
  final double totalAmount;
  final double deliveryFee;
  final double tip;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? deliveredAt;
  final double? distance;

  const OrderModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.customerAddress,
    required this.storeName,
    required this.storeAddress,
    required this.items,
    required this.totalAmount,
    required this.deliveryFee,
    required this.tip,
    required this.status,
    required this.createdAt,
    this.deliveredAt,
    this.distance,
  });

  double get grandTotal => totalAmount + deliveryFee + tip;

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  OrderModel copyWith({
    String? id,
    String? customerName,
    String? customerPhone,
    String? customerAddress,
    String? storeName,
    String? storeAddress,
    List<OrderItem>? items,
    double? totalAmount,
    double? deliveryFee,
    double? tip,
    OrderStatus? status,
    DateTime? createdAt,
    DateTime? deliveredAt,
    double? distance,
  }) {
    return OrderModel(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      customerAddress: customerAddress ?? this.customerAddress,
      storeName: storeName ?? this.storeName,
      storeAddress: storeAddress ?? this.storeAddress,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      tip: tip ?? this.tip,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      distance: distance ?? this.distance,
    );
  }
}
