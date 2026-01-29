import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final body = await context.request.json();

  await SupabaseService.client.from('carts').insert({
    'user_id': body['user_id'],
  });

  return Response.json(body: {'message': 'Cart created'});
}
