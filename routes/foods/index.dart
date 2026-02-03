import 'package:dart_frog/dart_frog.dart';
import '../../lib/models/food.dart';
import '../../lib/src/services/food_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final service = context.read<FoodService>();

  if (context.request.method == HttpMethod.get) {
    try {
      final queryParams = context.request.uri.queryParameters;
      if (queryParams.containsKey('restaurant_id')) {
        final restaurantId = int.tryParse(queryParams['restaurant_id']!);
        if (restaurantId != null) {
          final foods = await service.getFoodsByRestaurant(restaurantId);
          return Response.json(body: foods);
        }
      }

      final foods = await service.getAllFoods();
      return Response.json(body: foods);
    } catch (e) {
      return Response.json(statusCode: 500, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.post) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      final food = FoodModel.fromJson(body);
      await service.createFood(food);
      return Response.json(body: {'message': 'Food created'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  return Response(statusCode: 405);
}
