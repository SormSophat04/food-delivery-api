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
    final name = body['name'] as String?;
    final phone = body['phone'] as String?;

    if (email == null || password == null || name == null || phone == null) {
      return Response.json(
        statusCode: 400,
        body: {'error': 'Email, password, name, and phone required'},
      );
    }

    final response = await SupabaseService.client.auth.signUp(
      email: email,
      password: password,
      data: {
        'name': name,
        'phone': phone,
        // Default role, can be admin or user
        'role': 'user',
      },
    );

    // Also create profile in 'profiles' table if triggers aren't set up
    // Assuming Supabase triggers handle profile creation from auth.users or we do it manually here.
    // For now, let's rely on the auth response.

    return Response.json(body: {
      'user': response.user,
      'message':
          'Registration successful. Please check your email for verification if enabled.',
    });
  } catch (e) {
    return Response.json(statusCode: 400, body: {'error': e.toString()});
  }
}
