import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';
import 'package:supabase/supabase.dart' hide HttpMethod;

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.post) {
    final body = await context.request.json() as Map<String, dynamic>;

    await SupabaseService.client.from('restaurants').insert(body);

    return Response.json(body: {
      'success': true,
      'data': body,
    }, statusCode: 201);
  }

  if (context.request.method == HttpMethod.get) {
    final data = await SupabaseService.client
        .from('restaurants')
        .select()
        .eq('is_open', true);
    return Response.json(body: data);
  }

  return Response(statusCode: 405);
}
