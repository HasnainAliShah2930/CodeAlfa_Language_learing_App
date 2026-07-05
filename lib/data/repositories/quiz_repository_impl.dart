import '../../core/network/api_service.dart';
import '../../core/services/content_generator.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../models/quiz_model.dart';

class QuizRepositoryImpl implements QuizRepository {
  final ApiService apiService;

  QuizRepositoryImpl(this.apiService);

  @override
  Future<List<QuizModel>> getAllQuizzes() async {
    try {
      final response = await apiService.dio.get('/quizzes');
      if (response.data['success'] == true) {
        final data = response.data['data'] as List?;
        return data?.map((e) => QuizModel.fromJson(e)).toList() ?? [];
      }
    } catch (_) {}
    return [];
  }

  @override
  Future<List<QuizModel>> getQuizByLesson(int lessonId) async {
    try {
      // NOTE: this used to call '/quiz/$lessonId' which doesn't exist (the
      // router is mounted at '/api/quizzes', and there was no lesson-scoped
      // route at all). Fixed to the real endpoint below.
      final response = await apiService.dio.get('/quizzes/lesson/$lessonId');
      if (response.data['success'] == true) {
        final data = response.data['data'] as List?;
        final quizzes = data?.map((e) => QuizModel.fromJson(e)).toList() ?? [];
        if (quizzes.isNotEmpty) return quizzes;
      }
    } catch (_) {
      // Backend unreachable - fall back to an offline generated quiz.
    }
    return ContentGenerator.generateQuiz(lessonId);
  }

  @override
  Future<List<QuestionModel>> getQuizQuestions(int quizId) async {
    try {
      final response = await apiService.dio.get('/quizzes/$quizId/questions');
      if (response.data['success'] == true) {
        final data = response.data['data'] as List?;
        final questions = data?.map((e) => QuestionModel.fromJson(e)).toList() ?? [];
        if (questions.isNotEmpty) return questions;
      }
    } catch (_) {}
    return ContentGenerator.generateQuestions(quizId);
  }

  @override
  Future<void> submitQuizResult(int quizId, int score, int totalQuestions) async {
    try {
      await apiService.dio.post('/quizzes/submit', data: {
        'quiz_id': quizId,
        'score': score,
        'total_questions': totalQuestions,
      });
    } catch (_) {
      // Offline: silently ignore: local progress is still tracked via
      // ProgressRepository/Hive so the user's session isn't blocked.
    }
  }
}
