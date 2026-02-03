class OrderModel {
  final int id;
  final String userId;
  final int restaurantId;
  final double totalPrice;
  final String status;

  OrderModel({
    required this.id,
    required this.userId,
    required this.restaurantId,
    required this.totalPrice,
    required this.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as int,
      userId: json['user_id'] as String,
      restaurantId: json['restaurant_id'] as int,
      totalPrice: (json['total_price'] as num).toDouble(),
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'restaurant_id': restaurantId,
        'total_price': totalPrice,
        'status': status,
      };
}
