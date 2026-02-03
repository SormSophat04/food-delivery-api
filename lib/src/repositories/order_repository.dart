import '../../models/order.dart';

abstract class OrderRepository {
  Future<List<OrderModel>> getAllOrders();
  Future<OrderModel?> getOrderById(int id);
  Future<List<OrderModel>> getOrdersByUser(String userId);
  Future<void> createOrder(OrderModel order);
  Future<void> updateOrderStatus(int id, String status);
  Future<void> deleteOrder(int id);
}
