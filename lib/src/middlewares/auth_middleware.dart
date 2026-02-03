import 'package:dart_frog/dart_frog.dart';
import 'package:supabase/supabase.dart';
import '../supabase_service.dart';

Handler authMiddleware(Handler handler) {
  return (context) async {
    // Skip auth for authentication endpoints
    if (context.request.uri.path.startsWith('/auth/')) {
      return handler(context);
    }

    final authHeader = context.request.headers['Authorization'];
    if (authHeader == null || !authHeader.startsWith('Bearer ')) {
      return Response(statusCode: 401, body: 'Missing Authorization header');
    }

    final token = authHeader.substring(7);

    try {
      final userResponse = await SupabaseService.client.auth.getUser(token);
      final user = userResponse.user;

      if (user == null) {
        return Response(statusCode: 401, body: 'Invalid token');
      }

      // Provided user to the downstream handler
      return handler(context.provide<User>(() => user));
    } catch (e) {
      return Response(statusCode: 401, body: 'Authentication failed: $e');
    }
  };
}
