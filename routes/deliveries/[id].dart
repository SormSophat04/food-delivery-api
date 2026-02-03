import 'package:dart_frog/dart_frog.dart';
import '../../lib/src/services/delivery_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final service = context.read<DeliveryService>();
  final intId = int.tryParse(id);

  if (intId == null) {
    return Response.json(statusCode: 400, body: {'error': 'Invalid ID'});
  }

  if (context.request.method == HttpMethod.get) {
    final delivery = await service.getDeliveryById(intId);
    if (delivery == null) {
      return Response.json(
          statusCode: 404, body: {'error': 'Delivery not found'});
    }
    return Response.json(body: delivery);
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

      await service.updateDeliveryStatus(intId, status);
      return Response.json(body: {'message': 'Delivery status updated'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  return Response(statusCode: 405);
}
