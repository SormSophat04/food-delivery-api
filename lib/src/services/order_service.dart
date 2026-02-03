import '../../models/order.dart';
import '../repositories/order_repository.dart';
import '../supabase_service.dart';

class OrderService implements OrderRepository {
  final _client = SupabaseService.client;

  @override
  Future<List<OrderModel>> getAllOrders() async {
    try {
      final response = await _client.from('orders').select();
      final data = response as List<dynamic>;
      return data
          .map((json) => OrderModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<OrderModel?> getOrderById(int id) async {
    try {
      final response =
          await _client.from('orders').select().eq('id', id).single();
      return OrderModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<OrderModel>> getOrdersByUser(String userId) async {
    try {
      final response =
          await _client.from('orders').select().eq('user_id', userId);
      final data = response as List<dynamic>;
      return data
          .map((json) => OrderModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> createOrder(OrderModel order) async {
    await _client.from('orders').insert(order.toJson());
  }

  @override
  Future<void> updateOrderStatus(int id, String status) async {
    await _client.from('orders').update({'status': status}).eq('id', id);
  }

  @override
  Future<void> deleteOrder(int id) async {
    await _client.from('orders').delete().eq('id', id);
  }
}
