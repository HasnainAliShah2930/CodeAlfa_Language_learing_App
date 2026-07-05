import '../../data/models/user_model.dart';

abstract class AuthRepository {
  Future<Map<String, dynamic>> login(String email, String password);
  Future<void> register(String name, String email, String password);
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile({String? name, String? email, String? password, String? profileImage});
  Future<String> uploadImage(String filePath);
  Future<void> logout();
  Future<bool> isLoggedIn();
}
