import '../../models/cart.dart';
import '../repositories/cart_repository.dart';
import '../supabase_service.dart';

class CartService implements CartRepository {
  final _client = SupabaseService.client;

  @override
  Future<List<CartModel>> getCartByUser(String userId) async {
    try {
      final response =
          await _client.from('carts').select().eq('user_id', userId);
      final data = response as List<dynamic>;
      return data
          .map((json) => CartModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> addToCart(CartModel item) async {
    await _client.from('carts').insert(item.toJson());
  }

  @override
  Future<void> updateCartItemQuantity(int id, int quantity) async {
    await _client.from('carts').update({'quantity': quantity}).eq('id', id);
  }

  @override
  Future<void> removeFromCart(int id) async {
    await _client.from('carts').delete().eq('id', id);
  }

  @override
  Future<void> clearCart(String userId) async {
    await _client.from('carts').delete().eq('user_id', userId);
  }
}
