import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/models/restaurant.dart';
import 'package:food_delivery_supabase/src/services/restaurant_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final service = context.read<RestaurantService>();
  final intId = int.tryParse(id);

  if (intId == null) {
    return Response.json(statusCode: 400, body: {'error': 'Invalid ID'});
  }

  if (context.request.method == HttpMethod.get) {
    final restaurant = await service.getRestaurantById(intId);
    if (restaurant == null) {
      return Response.json(
          statusCode: 404, body: {'error': 'Restaurant not found'});
    }
    return Response.json(body: restaurant);
  }

  if (context.request.method == HttpMethod.put) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      // Ensure ID in body matches URL or overwrite it
      body['id'] = intId;
      final restaurant = RestaurantModel.fromJson(body);
      await service.updateRestaurant(restaurant);
      return Response.json(body: {'message': 'Restaurant updated'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.delete) {
    await service.deleteRestaurant(intId);
    return Response.json(body: {'message': 'Restaurant deleted'});
  }

  return Response(statusCode: 405);
}
