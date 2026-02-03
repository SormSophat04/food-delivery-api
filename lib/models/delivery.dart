class DeliveryModel {
  final int id;
  final int orderId;
  final int driverId;
  final String status;

  DeliveryModel({
    required this.id,
    required this.orderId,
    required this.driverId,
    required this.status,
  });

  factory DeliveryModel.fromJson(Map<String, dynamic> json) {
    return DeliveryModel(
      id: json['id'] as int,
      orderId: json['order_id'] as int,
      driverId: json['driver_id'] as int,
      status: json['status'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_id': orderId,
        'driver_id': driverId,
        'status': status,
      };
}
