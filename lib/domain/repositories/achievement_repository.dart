import '../../data/models/achievement_model.dart';

abstract class AchievementRepository {
  Future<List<AchievementModel>> getAllAchievements();
  Future<List<AchievementModel>> getUserAchievements(int userId);
}
