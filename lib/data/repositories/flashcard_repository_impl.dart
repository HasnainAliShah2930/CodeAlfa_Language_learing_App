import 'package:hive/hive.dart';
import '../models/flashcard_model.dart';
import '../../core/services/content_generator.dart';

abstract class FlashcardRepository {
  Future<List<FlashcardModel>> getFlashcards(String lessonId);
  Future<void> addFlashcard(FlashcardModel flashcard);
}

class FlashcardRepositoryImpl implements FlashcardRepository {
  final Box<FlashcardModel> flashcardBox;

  FlashcardRepositoryImpl(this.flashcardBox);

  @override
  Future<List<FlashcardModel>> getFlashcards(String lessonId) async {
    final existing = flashcardBox.values.where((f) => f.lessonId == lessonId).toList();
    
    // If we have enough cards already, return them
    if (existing.length >= 10) return existing;

    final lessonIdInt = int.tryParse(lessonId);
    List<FlashcardModel> list = [];
    
    if (lessonIdInt != null) {
      // Get vocabulary for current lesson
      final vocab = ContentGenerator.generateVocabulary(lessonIdInt);
      list.addAll(vocab.map((v) => FlashcardModel(
        id: '${lessonId}_${v.id}',
        lessonId: lessonId,
        question: v.word,
        answer: v.meaning,
        translation: v.meaning,
        pronunciation: v.pronunciation ?? '',
      )));

      // If we still need more cards, pull from adjacent lessons in the same language
      if (list.length < 10) {
        final langId = lessonIdInt ~/ 100;
        for (int i = 1; i <= 5 && list.length < 10; i++) {
          final otherLessonId = (langId * 100) + i;
          if (otherLessonId == lessonIdInt) continue;
          
          final otherVocab = ContentGenerator.generateVocabulary(otherLessonId);
          list.addAll(otherVocab.map((v) => FlashcardModel(
            id: '${lessonId}_other_${v.id}',
            lessonId: lessonId,
            question: v.word,
            answer: v.meaning,
            translation: v.meaning,
            pronunciation: v.pronunciation ?? '',
          )));
        }
      }
    }

    // Save generated cards to box if they don't exist
    for (var f in list) {
      if (!flashcardBox.containsKey(f.id)) {
        await flashcardBox.put(f.id, f);
      }
    }
    
    // Return all cards for this lesson (including custom ones added by user)
    return flashcardBox.values.where((f) => f.lessonId == lessonId).toList();
  }

  @override
  Future<void> addFlashcard(FlashcardModel flashcard) async {
    await flashcardBox.put(flashcard.id, flashcard);
  }
}
