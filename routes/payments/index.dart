import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final body = await context.request.json() as Map<String, dynamic>;

  await SupabaseService.client.from('payments').insert(body);

  return Response.json(body: {'message': 'Payment recorded'});
}
