import 'package:dart_frog/dart_frog.dart';
import '../../lib/src/services/user_service.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.get) {
    try {
      final userService = context.read<UserService>();
      final users = await userService.getUsers();
      return Response.json(body: users);
    } catch (e) {
      return Response(statusCode: 500, body: 'Internal Server Error');
    }
  }

  return Response(statusCode: 405);
}
