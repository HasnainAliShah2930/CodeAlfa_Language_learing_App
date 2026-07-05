import 'package:hive/hive.dart';
import '../../core/constants/app_constants.dart';

part 'user_model.g.dart';

@HiveType(typeId: 5)
class UserModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String email;
  @HiveField(3)
  final String? profileImage;
  @HiveField(4)
  final String? createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    String? img = json['profile_image'];
    if (img != null && !img.startsWith('http')) {
      // Correctly format the URL if it's just a filename from the backend
      final baseUrl = AppConstants.apiBaseUrl.replaceAll('/api', '');
      img = '$baseUrl/uploads/$img';
    }

    return UserModel(
      id: json['id'],
      name: json['full_name'] ?? json['name'] ?? "",
      email: json['email'] ?? "",
      profileImage: img,
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profile_image': profileImage,
      'created_at': createdAt,
    };
  }
}
