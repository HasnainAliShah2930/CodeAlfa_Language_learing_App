import 'package:hive/hive.dart';

part 'lesson_model.g.dart';

@HiveType(typeId: 1)
class LessonModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final int languageId;
  @HiveField(2)
  final String lessonTitle;
  @HiveField(3)
  final String? lessonDescription;
  @HiveField(4)
  final String? lessonLevel;
  @HiveField(5)
  final String? lessonVideo;
  @HiveField(6)
  final double progress;
  @HiveField(7)
  final bool isCompleted;

  LessonModel({
    required this.id,
    required this.languageId,
    required this.lessonTitle,
    this.lessonDescription,
    this.lessonLevel,
    this.lessonVideo,
    this.progress = 0.0,
    this.isCompleted = false,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) {
    return LessonModel(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      languageId: int.tryParse(json['language_id']?.toString() ?? '0') ?? 0,
      lessonTitle: json['lesson_title'] ?? "",
      lessonDescription: json['lesson_description'],
      lessonLevel: json['lesson_level'],
      lessonVideo: json['lesson_video'],
      progress: (json['progress'] ?? 0.0).toDouble(),
      isCompleted: json['is_completed'] == 1 || json['is_completed'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'language_id': languageId,
      'lesson_title': lessonTitle,
      'lesson_description': lessonDescription,
      'lesson_level': lessonLevel,
      'lesson_video': lessonVideo,
      'progress': progress,
      'is_completed': isCompleted,
    };
  }
}
