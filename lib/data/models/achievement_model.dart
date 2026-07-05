import 'package:hive/hive.dart';

part 'achievement_model.g.dart';

@HiveType(typeId: 9)
class AchievementModel extends HiveObject {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final String description;
  @HiveField(3)
  final String icon;
  @HiveField(4)
  final bool isUnlocked;
  @HiveField(5)
  final DateTime? unlockedAt;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      id: json['id'],
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      icon: json['badge_image'] ?? "",
      isUnlocked: json['is_unlocked'] == 1 || json['is_unlocked'] == true,
      unlockedAt: json['earned_at'] != null ? DateTime.tryParse(json['earned_at']) : null,
    );
  }
}
