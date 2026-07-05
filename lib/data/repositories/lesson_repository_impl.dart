import '../../core/network/api_service.dart';
import '../../core/services/content_generator.dart';
import '../../domain/repositories/lesson_repository.dart';
import '../models/lesson_model.dart';

class LessonRepositoryImpl implements LessonRepository {
  final ApiService apiService;

  LessonRepositoryImpl(this.apiService);

  @override
  Future<List<LessonModel>> getLessons(int languageId) async {
    try {
      // NOTE: this used to call '/lessons/$languageId', which actually hit the
      // single-lesson-by-id backend route (treating the language id as a
      // lesson id). The backend now exposes a dedicated endpoint for this.
      final response = await apiService.dio.get('/lessons/language/$languageId');
      if (response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        final lessons = data.map((e) => LessonModel.fromJson(e)).toList();
        if (lessons.isNotEmpty) return lessons;
      }
    } catch (_) {
      // Backend unreachable or not set up yet - fall back to offline content
      // below so the app still works without a server.
    }
    return ContentGenerator.generateLessons(languageId);
  }

  @override
  Future<void> addLesson(int languageId, String title, String description, String level) async {
    await apiService.dio.post('/lessons', data: {
      'language_id': languageId,
      'lesson_title': title,
      'lesson_description': description,
      'lesson_level': level,
    });
  }
}
