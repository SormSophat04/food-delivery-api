import 'package:dart_frog/dart_frog.dart';
import '../../lib/models/delivery.dart';
import '../../lib/src/services/delivery_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final service = context.read<DeliveryService>();

  if (context.request.method == HttpMethod.get) {
    try {
      final deliveries = await service.getAllDeliveries();
      return Response.json(body: deliveries);
    } catch (e) {
      return Response.json(statusCode: 500, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.post) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      final delivery = DeliveryModel.fromJson(body);
      await service.createDelivery(delivery);
      return Response.json(body: {'message': 'Delivery created'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  return Response(statusCode: 405);
}
