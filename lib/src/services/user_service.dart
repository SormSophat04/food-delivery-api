import 'package:food_delivery_supabase/models/user.dart';
import 'package:food_delivery_supabase/src/repositories/user_repository.dart';
import 'package:food_delivery_supabase/src/supabase_service.dart';

class UserService implements UserRepository {
  final _client = SupabaseService.client;

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await _client.from('profiles').select();
      final data = response as List<dynamic>;
      return data
          .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<UserModel?> getUserProfile(String id) async {
    try {
      final response =
          await _client.from('profiles').select().eq('id', id).single();

      return UserModel.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> createUserProfile(UserModel user) async {
    await _client.from('profiles').insert(user.toJson());
  }

  @override
  Future<void> updateUserProfile(UserModel user) async {
    await _client.from('profiles').update(user.toJson()).eq('id', user.id);
  }
}
