import 'package:dart_frog/dart_frog.dart';
import '../../lib/src/services/order_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final service = context.read<OrderService>();
  final intId = int.tryParse(id);

  if (intId == null) {
    return Response.json(statusCode: 400, body: {'error': 'Invalid ID'});
  }

  if (context.request.method == HttpMethod.get) {
    final order = await service.getOrderById(intId);
    if (order == null) {
      return Response.json(statusCode: 404, body: {'error': 'Order not found'});
    }
    return Response.json(body: order);
  }

  // Update Status
  if (context.request.method == HttpMethod.put) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      final status = body['status'] as String?;
      if (status == null) {
        return Response.json(
            statusCode: 400, body: {'error': 'Status required'});
      }

      await service.updateOrderStatus(intId, status);
      return Response.json(body: {'message': 'Order status updated'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.delete) {
    await service.deleteOrder(intId);
    return Response.json(body: {'message': 'Order deleted'});
  }

  return Response(statusCode: 405);
}
