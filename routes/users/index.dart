import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  final supabase = SupabaseService.client;

  if (context.request.method == HttpMethod.get) {
    final users = await supabase.from('users').select();
    return Response.json(body: users);
  }

  return Response(statusCode: 405);
}
