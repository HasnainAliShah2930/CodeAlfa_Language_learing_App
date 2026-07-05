import 'package:hive/hive.dart';

part 'progress_model.g.dart';

@HiveType(typeId: 10)
class ProgressModel extends HiveObject {
  @HiveField(0)
  final int totalLessons;
  @HiveField(1)
  final int completedLessons;
  @HiveField(2)
  final int totalScore;
  @HiveField(3)
  final int currentXP; 
  @HiveField(4)
  final int coins;
  @HiveField(5)
  final double dailyGoalProgress;
  @HiveField(6)
  final List<int> weeklyActivity;
  @HiveField(7)
  final int completedQuizzes;
  @HiveField(8)
  final int wordsLearned;

  ProgressModel({
    this.totalLessons = 0,
    this.completedLessons = 0,
    this.totalScore = 0,
    this.currentXP = 0,
    this.coins = 0,
    this.dailyGoalProgress = 0.0,
    this.weeklyActivity = const [0, 0, 0, 0, 0, 0, 0],
    this.completedQuizzes = 0,
    this.wordsLearned = 0,
  });

  factory ProgressModel.fromJson(Map<String, dynamic> json) {
    return ProgressModel(
      totalLessons: int.tryParse(json['total_lessons']?.toString() ?? '0') ?? 0,
      completedLessons: int.tryParse(json['completed_lessons']?.toString() ?? '0') ?? 0,
      totalScore: int.tryParse(json['total_score']?.toString() ?? '0') ?? 0,
      currentXP: int.tryParse(json['total_score']?.toString() ?? '0') ?? 0,
      coins: (int.tryParse(json['total_score']?.toString() ?? '0') ?? 0) ~/ 10,
      dailyGoalProgress: 0.0, 
      weeklyActivity: [10, 20, 15, 30, 0, 0, 0], 
      completedQuizzes: 0, // Should be added to SQL dashboard if needed
      wordsLearned: 0,
    );
  }
}
