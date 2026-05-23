enum OrderStatus {
  pending,
  accepted,
  reachedStore,
  pickedUp,
  onTheWay,
  delivered,
  cancelled,
}

extension OrderStatusExtension on OrderStatus {
  String get label {
    return switch (this) {
      OrderStatus.pending => 'Pending',
      OrderStatus.accepted => 'Accepted',
      OrderStatus.reachedStore => 'Reached Store',
      OrderStatus.pickedUp => 'Picked Up',
      OrderStatus.onTheWay => 'On the Way',
      OrderStatus.delivered => 'Delivered',
      OrderStatus.cancelled => 'Cancelled',
    };
  }

  String get apiValue {
    return switch (this) {
      OrderStatus.pending => 'pending',
      OrderStatus.accepted => 'accepted',
      OrderStatus.reachedStore => 'reached_store',
      OrderStatus.pickedUp => 'picked_up',
      OrderStatus.onTheWay => 'on_the_way',
      OrderStatus.delivered => 'delivered',
      OrderStatus.cancelled => 'cancelled',
    };
  }
}
