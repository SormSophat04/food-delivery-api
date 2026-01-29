import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final data = await SupabaseService.client
      .from('restaurants')
      .select('*, foods(*)')
      .eq('id', id)
      .single();

  return Response.json(body: data);
}
