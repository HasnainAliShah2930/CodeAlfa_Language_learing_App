import '../../core/network/api_service.dart';
import '../../domain/repositories/progress_repository.dart';

class ProgressRepositoryImpl implements ProgressRepository {
  final ApiService apiService;

  ProgressRepositoryImpl(this.apiService);

  @override
  Future<void> saveProgress(int lessonId, bool completed, int score) async {
    try {
      await apiService.dio.post('/progress', data: {
        'lesson_id': lessonId,
        'completed': completed,
        'score': score,
      });
    } catch (_) {
      // Backend unreachable - progress just isn't synced this session.
      // (Local completion state is still tracked in the lesson/quiz blocs.)
    }
  }

  @override
  Future<List<dynamic>> getUserProgress(int userId) async {
    try {
      final response = await apiService.dio.get('/progress/$userId');
      if (response.data['success'] == true) {
        return response.data['data'] as List;
      }
    } catch (_) {}
    return [];
  }

  @override
  Future<Map<String, dynamic>> getDashboardStats(int userId) async {
    try {
      final response = await apiService.dio.get('/progress/dashboard/$userId');
      if (response.data['success'] == true) {
        return response.data['stats'] as Map<String, dynamic>;
      }
    } catch (_) {}
    return {};
  }
}
