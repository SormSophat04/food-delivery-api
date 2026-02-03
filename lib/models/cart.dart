class CartModel {
  final int id;
  final String userId;
  final int foodId;
  final int quantity;

  CartModel({
    required this.id,
    required this.userId,
    required this.foodId,
    required this.quantity,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] as int,
      userId: json['user_id'] as String,
      foodId: json['food_id'] as int,
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'food_id': foodId,
        'quantity': quantity,
      };
}
