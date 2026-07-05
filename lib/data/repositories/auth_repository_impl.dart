import 'package:dio/dio.dart';
import '../../core/network/api_service.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final ApiService apiService;

  AuthRepositoryImpl(this.apiService);

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await apiService.dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });

    if (response.data['success'] == true) {
      await apiService.saveToken(response.data['token']);
      return response.data;
    } else {
      throw Exception(response.data['message'] ?? "Login failed");
    }
  }

  @override
  Future<void> register(String name, String email, String password) async {
    final response = await apiService.dio.post('/auth/register', data: {
      'full_name': name,
      'email': email,
      'password': password,
    });

    if (response.data['success'] != true) {
      throw Exception(response.data['message'] ?? "Registration failed");
    }
  }

  @override
  Future<UserModel> getProfile() async {
    final response = await apiService.dio.get('/auth/profile');
    return UserModel.fromJson(response.data);
  }

  @override
  Future<UserModel> updateProfile({String? name, String? email, String? password, String? profileImage}) async {
    final response = await apiService.dio.put('/auth/profile', data: {
      if (name != null) 'full_name': name,
      if (email != null) 'email': email,
      if (password != null) 'password': password,
      if (profileImage != null) 'profile_image': profileImage,
    });

    if (response.data['success'] == true) {
      return UserModel.fromJson(response.data['user']);
    } else {
      throw Exception(response.data['message'] ?? "Update failed");
    }
  }

  @override
  Future<String> uploadImage(String filePath) async {
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(filePath),
    });

    final response = await apiService.dio.post('/upload/image', data: formData);

    if (response.data['success'] == true) {
      return response.data['filename'];
    } else {
      throw Exception("Image upload failed");
    }
  }

  @override
  Future<void> logout() async {
    await apiService.deleteToken();
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await apiService.getToken();
    return token != null;
  }
}
