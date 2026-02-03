import 'package:dotenv/dotenv.dart';
import 'package:supabase/supabase.dart';

class SupabaseService {
  static final env = DotEnv(includePlatformEnvironment: true)..load();
  static final SupabaseClient client = SupabaseClient(
    env['SUPABASE_URL'] ?? '',
    env['SUPABASE_SERVICE_ROLE_KEY'] ?? '',
  );
}
