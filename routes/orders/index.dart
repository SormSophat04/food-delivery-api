import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.post) {
    final body = await context.request.json();

    final order = await SupabaseService.client
        .from('orders')
        .insert(body as Map<String, dynamic>)
        .select()
        .single();

    return Response.json(body: order);
  }

  final orders = await SupabaseService.client.from('orders').select();
  return Response.json(body: orders);
}
