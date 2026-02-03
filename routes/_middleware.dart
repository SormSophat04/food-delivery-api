import 'package:dart_frog/dart_frog.dart';

import '../lib/src/middlewares/auth_middleware.dart';
import '../lib/src/middlewares/logger_middleware.dart';
import '../lib/src/middlewares/provider_middleware.dart';

Handler middleware(Handler handler) {
  return handler
      .use(authMiddleware)
      .use(providerMiddleware)
      .use(loggerMiddleware);
}
