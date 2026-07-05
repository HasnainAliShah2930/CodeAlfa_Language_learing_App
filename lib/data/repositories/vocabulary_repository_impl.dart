import '../models/vocabulary_model.dart';
import '../../core/network/api_service.dart';
import '../../core/services/content_generator.dart';
import '../../domain/repositories/vocabulary_repository.dart';

class VocabularyRepositoryImpl implements VocabularyRepository {
  final ApiService apiService;

  VocabularyRepositoryImpl(this.apiService);

  @override
  Future<List<VocabularyModel>> getVocabByLesson(int lessonId) async {
    try {
      final response = await apiService.dio.get('/vocabulary/lesson/$lessonId');
      if (response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        final vocab = data.map((e) => VocabularyModel.fromJson(e)).toList();
        if (vocab.isNotEmpty) return vocab;
      }
    } catch (_) {
      // Backend unreachable - fall back to offline content.
    }
    return ContentGenerator.generateVocabulary(lessonId);
  }

  @override
  Future<void> addVocab(int lessonId, String word, String meaning) async {
    await apiService.dio.post('/vocabulary', data: {
      'lesson_id': lessonId,
      'word': word,
      'meaning': meaning,
    });
  }
}
