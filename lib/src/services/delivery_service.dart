import '../../models/delivery.dart';
import '../repositories/delivery_repository.dart';
import '../supabase_service.dart';

class DeliveryService implements DeliveryRepository {
  final _client = SupabaseService.client;

  @override
  Future<List<DeliveryModel>> getAllDeliveries() async {
    try {
      final response = await _client.from('deliveries').select();
      final data = response as List<dynamic>;
      return data
          .map((json) => DeliveryModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<DeliveryModel?> getDeliveryById(int id) async {
    try {
      final response =
          await _client.from('deliveries').select().eq('id', id).single();
      return DeliveryModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<DeliveryModel?> getDeliveryByOrder(int orderId) async {
    try {
      final response = await _client
          .from('deliveries')
          .select()
          .eq('order_id', orderId)
          .single();
      return DeliveryModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> createDelivery(DeliveryModel delivery) async {
    await _client.from('deliveries').insert(delivery.toJson());
  }

  @override
  Future<void> updateDeliveryStatus(int id, String status) async {
    await _client.from('deliveries').update({'status': status}).eq('id', id);
  }
}
