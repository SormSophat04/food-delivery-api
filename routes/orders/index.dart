import 'package:dart_frog/dart_frog.dart';
import '../../lib/models/order.dart';
import '../../lib/src/services/order_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final service = context.read<OrderService>();

  if (context.request.method == HttpMethod.get) {
    try {
      final queryParams = context.request.uri.queryParameters;
      if (queryParams.containsKey('user_id')) {
        final userId = queryParams['user_id']!;
        final orders = await service.getOrdersByUser(userId);
        return Response.json(body: orders);
      }

      final orders = await service.getAllOrders();
      return Response.json(body: orders);
    } catch (e) {
      return Response.json(statusCode: 500, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.post) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      final order = OrderModel.fromJson(body);
      await service.createOrder(order);
      return Response.json(body: {'message': 'Order created'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  return Response(statusCode: 405);
}
