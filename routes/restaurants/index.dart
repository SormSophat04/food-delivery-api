import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final data = await SupabaseService.client
      .from('restaurants')
      .select()
      .eq('is_open', true);

  return Response.json(body: data);
}
