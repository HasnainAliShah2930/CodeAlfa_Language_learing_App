import '../../data/models/quiz_model.dart';

abstract class QuizRepository {
  Future<List<QuizModel>> getAllQuizzes();
  Future<List<QuizModel>> getQuizByLesson(int lessonId);
  Future<List<QuestionModel>> getQuizQuestions(int quizId);
  Future<void> submitQuizResult(int quizId, int score, int totalQuestions);
}
