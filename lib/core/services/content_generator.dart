import '../../data/models/language_model.dart';
import '../../data/models/lesson_model.dart';
import '../../data/models/vocabulary_model.dart';
import '../../data/models/phrase_model.dart';
import '../../data/models/quiz_model.dart';
import 'offline_content_data.dart';

/// Generates real, offline-available content (languages, lessons,
/// vocabulary, phrases and quizzes) so the app is fully usable even when
/// the backend API can't be reached. Language ids match the backend seed
/// order: 1=French, 2=German, 3=Spanish, 4=Arabic, 5=Chinese.
class ContentGenerator {
  static List<LanguageModel> generateLanguages() {
    return List.generate(kOfflineLanguageCodes.length, (i) {
      final code = kOfflineLanguageCodes[i];
      return Remove-Item -Force .git\index.lockModel(
        id: i + 1,
        languageName: kOfflineLanguageNames[code] ?? 'Unknown',
        languageImage: _getFlagForCode(code),
      );
    });
  }

  static String _getFlagForCode(String code) {
    switch (code) {
      case 'fr': return '🇫🇷';
      case 'de': return '🇩🇪';
      case 'es': return '🇪🇸';
      case 'ar': return '🇸🇦';
      case 'zh': return '🇨🇳';
      default: return '🌍';
    }
  }

  static String? _codeForLanguageId(int langId) {
    if (langId < 1 || langId > kOfflineLanguageCodes.length) return null;
    return kOfflineLanguageCodes[langId - 1];
  }

  static List<LessonModel> generateLessons(int langId) {
    return List.generate(kOfflineTopics.length, (index) {
      final topic = kOfflineTopics[index];
      final level = index < 10 ? 'Beginner' : (index < 20 ? 'Intermediate' : 'Advanced');
      return LessonModel(
        id: (langId * 100) + index + 1,
        languageId: langId,
        lessonTitle: topic.title,
        lessonDescription: topic.description,
        lessonLevel: level,
        progress: 0.0,
        isCompleted: false,
      );
    });
  }

  static List<VocabularyModel> generateVocabulary(int lessonId) {
    final langId = lessonId ~/ 100;
    final topicIndex = (lessonId % 100) - 1;
    final code = _codeForLanguageId(langId);
    if (code == null || topicIndex < 0 || topicIndex >= kOfflineTopics.length) {
      return [];
    }
    final topic = kOfflineTopics[topicIndex];
    return List.generate(topic.words.length, (index) {
      final w = topic.words[index];
      final pair = w.byLang[code] ?? [w.en, ''];
      return VocabularyModel(
        id: (lessonId * 1000) + index,
        lessonId: lessonId,
        word: pair[0],
        meaning: w.en,
        pronunciation: pair[1],
        audioUrl: '',
        category: topic.title,
        isFavorite: false,
      );
    });
  }

  static List<PhraseModel> generatePhrases(int langId) {
    final code = _codeForLanguageId(langId);
    if (code == null) return [];
    // kOfflinePhrases rows are [en, fr, de, es, ar, zh] matching kOfflineLanguageCodes order.
    final colIndex = kOfflineLanguageCodes.indexOf(code) + 1;
    return List.generate(kOfflinePhrases.length, (index) {
      final row = kOfflinePhrases[index];
      return PhraseModel(
        id: (langId * 1000) + index,
        languageId: langId,
        phrase: row[colIndex],
        translation: row[0],
      );
    });
  }

  /// One auto-generated quiz per lesson, built from that lesson's own
  /// vocabulary (so it always matches whatever content the lesson has).
  static List<QuizModel> generateQuiz(int lessonId) {
    final vocab = generateVocabulary(lessonId);
    if (vocab.length < 4) return [];
    final topicIndex = (lessonId % 100) - 1;
    final title = (topicIndex >= 0 && topicIndex < kOfflineTopics.length)
        ? kOfflineTopics[topicIndex].title
        : 'Lesson';
    
    final questions = generateQuestions(lessonId);
    
    return [
      QuizModel(
        id: lessonId,
        lessonId: lessonId,
        quizTitle: '$title Quiz',
        totalQuestions: questions.length,
        questions: questions,
      ),
      QuizModel(
        id: lessonId + 10000, // Secondary quiz
        lessonId: lessonId,
        quizTitle: '$title Practice Quiz',
        totalQuestions: questions.length,
        questions: questions.reversed.toList(),
      ),
    ];
  }

  static List<QuestionModel> generateQuestions(int quizId) {
    // quizId == lessonId in the offline generator (one quiz per lesson).
    final vocab = generateVocabulary(quizId % 10000); // Handle secondary quiz ids
    if (vocab.length < 4) return [];
    final questionCount = vocab.length < 10 ? vocab.length : 10; // Up to 10 questions

    return List.generate(questionCount, (i) {
      final correct = vocab[i];
      final distractors = <String>[];
      for (int offset = 1; distractors.length < 3; offset++) {
        final candidate = vocab[(i + offset) % vocab.length];
        if (candidate.meaning != correct.meaning && !distractors.contains(candidate.meaning)) {
          distractors.add(candidate.meaning);
        }
        if (offset > vocab.length + 3) break; // safety valve
      }
      while (distractors.length < 3) {
        distractors.add('None of these');
      }

      final correctPosition = i % 4; // 0..3
      final options = <String>[...distractors];
      options.insert(correctPosition, correct.meaning);

      return QuestionModel(
        id: (quizId * 100) + i,
        quizId: quizId,
        question: 'What does "${correct.word}" mean?',
        option1: options[0],
        option2: options[1],
        option3: options[2],
        option4: options[3],
        correctAnswer: correctPosition + 1,
      );
    });
  }
}
