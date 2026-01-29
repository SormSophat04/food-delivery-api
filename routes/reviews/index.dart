import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final reviews = await SupabaseService.client
      .from('reviews')
      .select('*, users(name)');

  return Response.json(body: reviews);
}
