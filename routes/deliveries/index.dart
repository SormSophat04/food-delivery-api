
import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final deliveries = await SupabaseService.client
      .from('deliveries')
      .select('*, drivers(*), orders(*)');

  return Response.json(body: deliveries);
}
