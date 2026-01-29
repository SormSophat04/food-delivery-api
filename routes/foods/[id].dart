import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final food =
      await SupabaseService.client.from('foods').select().eq('id', id).single();

  return Response.json(body: food);
}
