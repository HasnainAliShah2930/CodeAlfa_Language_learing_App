import '../../core/network/api_service.dart';
import '../../domain/repositories/achievement_repository.dart';
import '../models/achievement_model.dart';

class AchievementRepositoryImpl implements AchievementRepository {
  final ApiService apiService;

  AchievementRepositoryImpl(this.apiService);

  @override
  Future<List<AchievementModel>> getAllAchievements() async {
    try {
      final response = await apiService.dio.get('/achievements');
      if (response.data['success'] == true) {
        final data = response.data['data'] as List?;
        return data?.map((e) => AchievementModel.fromJson(e)).toList() ?? [];
      }
    } catch (_) {
      // Backend unreachable - achievements simply aren't available offline.
    }
    return [];
  }

  @override
  Future<List<AchievementModel>> getUserAchievements(int userId) async {
    try {
      final response = await apiService.dio.get('/achievements/user/$userId');
      if (response.data['success'] == true) {
        final data = response.data['data'] as List?;
        return data?.map((e) => AchievementModel.fromJson(e)).toList() ?? [];
      }
    } catch (_) {}
    return [];
  }
}
