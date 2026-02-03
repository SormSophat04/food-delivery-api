import 'package:dart_frog/dart_frog.dart';
import '../../lib/models/food.dart';
import '../../lib/src/services/food_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final service = context.read<FoodService>();
  final intId = int.tryParse(id);

  if (intId == null) {
    return Response.json(statusCode: 400, body: {'error': 'Invalid ID'});
  }

  if (context.request.method == HttpMethod.get) {
    final food = await service.getFoodById(intId);
    if (food == null) {
      return Response.json(statusCode: 404, body: {'error': 'Food not found'});
    }
    return Response.json(body: food);
  }

  if (context.request.method == HttpMethod.put) {
    try {
      final body = await context.request.json() as Map<String, dynamic>;
      body['id'] = intId;
      final food = FoodModel.fromJson(body);
      await service.updateFood(food);
      return Response.json(body: {'message': 'Food updated'});
    } catch (e) {
      return Response.json(statusCode: 400, body: {'error': e.toString()});
    }
  }

  if (context.request.method == HttpMethod.delete) {
    await service.deleteFood(intId);
    return Response.json(body: {'message': 'Food deleted'});
  }

  return Response(statusCode: 405);
}
