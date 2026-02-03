import '../../models/cart.dart';

abstract class CartRepository {
  Future<List<CartModel>> getCartByUser(String userId);
  Future<void> addToCart(CartModel item);
  Future<void> updateCartItemQuantity(int id, int quantity);
  Future<void> removeFromCart(int id);
  Future<void> clearCart(String userId);
}
