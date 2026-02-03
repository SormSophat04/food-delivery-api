import 'package:dart_frog/dart_frog.dart';

Handler loggerMiddleware(Handler handler) {
  return (context) async {
    final startTime = DateTime.now();
    final response = await handler(context);
    final duration = DateTime.now().difference(startTime);

    print('[${startTime.toIso8601String()}] '
        '${context.request.method.value} ${context.request.uri.path} '
        '${response.statusCode} - ${duration.inMilliseconds}ms');

    return response;
  };
}
