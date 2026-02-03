import 'package:dart_frog/dart_frog.dart';
import '../../lib/src/services/cart_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final service = context.read<CartService>();
  final intId = int.tryParse(id);

  if (intId == null) {
    return Response.json(statusCode: 400, body: {'error': 'Invalid ID'});
  }

  if (context.request.method == HttpMethod.put) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      final quantity = body['quantity'] as int?;
      if (quantity == null) {
        return Response.json(
            statusCode: 400, body: {'error': 'Quantity required'});
      }

      await service.updateCartItemQuantity(intId, quantity);
      return Response.json(body: {'message': 'Cart item updated'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.delete) {
    await service.removeFromCart(intId);
    return Response.json(body: {'message': 'Item removed from cart'});
  }

  return Response(statusCode: 405);
}
