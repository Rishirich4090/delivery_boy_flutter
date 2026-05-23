class RiderModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String deliveryId;
  final double rating;
  final int totalDeliveries;
  final bool isVerified;
  final bool isOnline;

  const RiderModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.deliveryId,
    required this.rating,
    required this.totalDeliveries,
    required this.isVerified,
    required this.isOnline,
  });

  RiderModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? deliveryId,
    double? rating,
    int? totalDeliveries,
    bool? isVerified,
    bool? isOnline,
  }) {
    return RiderModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      deliveryId: deliveryId ?? this.deliveryId,
      rating: rating ?? this.rating,
      totalDeliveries: totalDeliveries ?? this.totalDeliveries,
      isVerified: isVerified ?? this.isVerified,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}
