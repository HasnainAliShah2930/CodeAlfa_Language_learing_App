import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/language_model.dart';
import '../../data/models/lesson_model.dart';
import '../../data/models/vocabulary_model.dart';
import '../../data/models/quiz_model.dart';
import '../../data/models/user_model.dart';
import '../../data/models/phrase_model.dart';
import '../../data/models/grammar_model.dart';
import '../../data/models/flashcard_model.dart';
import '../../data/models/achievement_model.dart';
import '../../data/models/progress_model.dart';

class HiveService {
  static const String userBoxName = 'users';
  static const String settingsBoxName = 'settings';
  static const String languageBoxName = 'languages';
  static const String lessonBoxName = 'lessons';
  static const String vocabularyBoxName = 'vocabulary';
  static const String grammarBoxName = 'grammar';
  static const String phraseBoxName = 'phrases';
  static const String flashcardBoxName = 'flashcards';
  static const String quizBoxName = 'quizzes';
  static const String progressBoxName = 'progress';
  static const String achievementBoxName = 'achievements';

  static Future<void> init() async {
    try {
      await Hive.initFlutter();
      _registerAdapters();
      await _openBoxes();
    } catch (_) {
      try {
        await Hive.deleteFromDisk();
        await Hive.initFlutter();
        // Re-register if needed, but usually adapters stay registered in memory
        _registerAdapters(); 
        await _openBoxes();
      } catch (__) {
        // Last resort: just try to open boxes without specific types or ignore
      }
    }
  }

  static void _registerAdapters() {
    try {
      if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(LanguageModelAdapter());
      if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(LessonModelAdapter());
      if (!Hive.isAdapterRegistered(2)) Hive.registerAdapter(VocabularyModelAdapter());
      if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(QuestionModelAdapter());
      if (!Hive.isAdapterRegistered(4)) Hive.registerAdapter(QuizModelAdapter());
      if (!Hive.isAdapterRegistered(5)) Hive.registerAdapter(UserModelAdapter());
      if (!Hive.isAdapterRegistered(6)) Hive.registerAdapter(PhraseModelAdapter());
      if (!Hive.isAdapterRegistered(7)) Hive.registerAdapter(GrammarModelAdapter());
      if (!Hive.isAdapterRegistered(8)) Hive.registerAdapter(FlashcardModelAdapter());
      if (!Hive.isAdapterRegistered(9)) Hive.registerAdapter(AchievementModelAdapter());
      if (!Hive.isAdapterRegistered(10)) Hive.registerAdapter(ProgressModelAdapter());
    } catch (_) {
      // Handle error
    }
  }

  static Future<void> _openBoxes() async {
    await Hive.openBox<UserModel>(userBoxName);
    await Hive.openBox(settingsBoxName);
    await Hive.openBox<LanguageModel>(languageBoxName);
    await Hive.openBox<LessonModel>(lessonBoxName);
    await Hive.openBox<VocabularyModel>(vocabularyBoxName);
    await Hive.openBox<GrammarModel>(grammarBoxName);
    await Hive.openBox<PhraseModel>(phraseBoxName);
    await Hive.openBox<FlashcardModel>(flashcardBoxName);
    await Hive.openBox<QuizModel>(quizBoxName);
    await Hive.openBox<ProgressModel>(progressBoxName);
    await Hive.openBox('favorites');
    await Hive.openBox<AchievementModel>(achievementBoxName);
    await Hive.openBox('dailyGoals');
    await Hive.openBox('history');
  }

  Box<T> getBox<T>(String name) => Hive.box<T>(name);
}
