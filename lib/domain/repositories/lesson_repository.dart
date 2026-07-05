import '../../data/models/lesson_model.dart';

abstract class LessonRepository {
  Future<List<LessonModel>> getLessons(int languageId);
  Future<void> addLesson(int languageId, String title, String description, String level);
}
