import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final queryParams = context.request.uri.queryParameters;
  final restaurantId = queryParams['restaurant_id'];
  final categoryId = queryParams['category_id'];

  var query = SupabaseService.client
      .from('foods')
      .select()
      .eq('is_available', true);

  if (restaurantId != null) {
    query = query.eq('restaurant_id', restaurantId);
  }

  if (categoryId != null) {
    query = query.eq('category_id', categoryId);
  }

  final foods = await query;

  return Response.json(body: foods);
}
