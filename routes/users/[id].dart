import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final user = await SupabaseService.client
      .from('users')
      .select()
      .eq('id', id)
      .single();

  return Response.json(body: user);
}
