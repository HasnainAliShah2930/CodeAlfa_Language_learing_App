import '../../data/models/vocabulary_model.dart';

abstract class VocabularyRepository {
  Future<List<VocabularyModel>> getVocabByLesson(int lessonId);
  Future<void> addVocab(int lessonId, String word, String meaning);
}
