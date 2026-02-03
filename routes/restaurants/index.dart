import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/models/restaurant.dart';
import 'package:food_delivery_supabase/src/services/restaurant_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final service = context.read<RestaurantService>();

  if (context.request.method == HttpMethod.get) {
    try {
      final restaurants = await service.getAllRestaurants();
      return Response.json(body: restaurants);
    } catch (e) {
      return Response.json(statusCode: 500, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.post) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      final restaurant = RestaurantModel.fromJson(body);
      await service.createRestaurant(restaurant);
      return Response.json(body: {'message': 'Restaurant created'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  return Response(statusCode: 405);
}
