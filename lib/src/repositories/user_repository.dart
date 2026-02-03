import '../../models/user.dart';

abstract class UserRepository {
  Future<List<UserModel>> getUsers();
  Future<UserModel?> getUserProfile(String id);
  Future<void> createUserProfile(UserModel user);
  Future<void> updateUserProfile(UserModel user);
}
