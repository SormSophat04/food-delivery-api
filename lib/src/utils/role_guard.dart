import 'package:supabase/supabase.dart';

class RoleGuard {
  // Checks if the user has the required role.
  // This assumes roles are stored in app_metadata['role'] or similar.
  // Adjust key as per specific Supabase setup.
  static bool hasRole(User user, String requiredRole) {
    final roles = user.appMetadata['role'] as String?;
    // Handling simple single role string.
    // If it's a list, use roles.contains(requiredRole).
    return roles == requiredRole;
  }
}
