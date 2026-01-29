import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final categories =
      await SupabaseService.client.from('categories').select();

  return Response.json(body: categories);
}
