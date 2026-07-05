abstract class ProgressRepository {
  Future<void> saveProgress(int lessonId, bool completed, int score);
  Future<List<dynamic>> getUserProgress(int userId);
  Future<Map<String, dynamic>> getDashboardStats(int userId);
}
