import 'package:dart_frog/dart_frog.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method != HttpMethod.post) {
    return Response(statusCode: 405);
  }

  try {
    final body = await context.request.json() as Map<String, dynamic>;
    final email = body['email'] as String?;
    final password = body['password'] as String?;

    if (email == null || password == null) {
      return Response.json(
        statusCode: 400,
        body: {'error': 'Email and password required'},
      );
    }

    final response = await SupabaseService.client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    return Response.json(body: {
      'access_token': response.session?.accessToken,
      'user': response.user,
    });
  } catch (e) {
    return Response.json(statusCode: 401, body: {'error': e.toString()});
  }
}
