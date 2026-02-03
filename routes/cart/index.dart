import 'package:dart_frog/dart_frog.dart';
import '../../lib/models/cart.dart';
import '../../lib/src/services/cart_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final service = context.read<CartService>();

  if (context.request.method == HttpMethod.get) {
    try {
      final queryParams = context.request.uri.queryParameters;
      if (queryParams.containsKey('user_id')) {
        final userId = queryParams['user_id']!;
        final cartItems = await service.getCartByUser(userId);
        return Response.json(body: cartItems);
      }
      return Response.json(
          statusCode: 400, body: {'error': 'user_id required'});
    } catch (e) {
      return Response.json(statusCode: 500, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.post) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      final item = CartModel.fromJson(body);
      await service.addToCart(item);
      return Response.json(body: {'message': 'Item added to cart'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.delete) {
    try {
      final queryParams = context.request.uri.queryParameters;
      if (queryParams.containsKey('user_id')) {
        final userId = queryParams['user_id']!;
        await service.clearCart(userId);
        return Response.json(body: {'message': 'Cart cleared'});
      }
      return Response.json(
          statusCode: 400, body: {'error': 'user_id required'});
    } catch (e) {
      return Response.json(statusCode: 500, body: {'error': e.toString()});
    }
  }

  return Response(statusCode: 405);
}
