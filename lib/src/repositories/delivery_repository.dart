import '../../models/delivery.dart';

abstract class DeliveryRepository {
  Future<List<DeliveryModel>> getAllDeliveries();
  Future<DeliveryModel?> getDeliveryById(int id);
  Future<DeliveryModel?> getDeliveryByOrder(int orderId);
  Future<void> createDelivery(DeliveryModel delivery);
  Future<void> updateDeliveryStatus(int id, String status);
}
