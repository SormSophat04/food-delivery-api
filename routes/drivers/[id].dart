import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  final driver = await SupabaseService.client
      .from('drivers')
      .select()
      .eq('id', id)
      .single();

  return Response.json(body: driver);
}
