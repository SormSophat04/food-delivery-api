import 'package:dart_frog/dart_frog.dart';
import '../../lib/src/services/user_service.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  if (context.request.method == HttpMethod.get) {
    try {
      final userService = context.read<UserService>();
      final user = await userService.getUserProfile(id);

      if (user == null) {
        return Response(statusCode: 404, body: 'User not found');
      }

      return Response.json(body: user);
    } catch (e) {
      return Response(statusCode: 500, body: 'Internal Server Error');
    }
  }

  return Response(statusCode: 405);
}
