import 'package:get_it/get_it.dart';
import '../network/api_service.dart';
import '../network/language_service.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/language_repository_impl.dart';
import '../../data/repositories/lesson_repository_impl.dart';
import '../../data/repositories/vocabulary_repository_impl.dart';
import '../../data/repositories/quiz_repository_impl.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../data/repositories/phrase_repository_impl.dart';
import '../../data/repositories/progress_repository_impl.dart';
import '../../data/repositories/achievement_repository_impl.dart';
import '../../data/repositories/grammar_repository_impl.dart';
import '../../data/repositories/flashcard_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/language_repository.dart';
import '../../domain/repositories/lesson_repository.dart';
import '../../domain/repositories/vocabulary_repository.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../../domain/repositories/progress_repository.dart';
import '../../domain/repositories/achievement_repository.dart';
import '../../domain/repositories/phrase_repository.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/language/language_bloc.dart';
import '../../presentation/bloc/theme/theme_bloc.dart';
import '../../presentation/bloc/quiz/quiz_bloc.dart';
import '../../presentation/bloc/lesson/lesson_bloc.dart';
import '../../presentation/bloc/vocabulary/vocabulary_bloc.dart';
import '../../presentation/bloc/splash/splash_bloc.dart';
import '../../presentation/bloc/phrase/phrase_bloc.dart';
import '../../presentation/bloc/progress/progress_bloc.dart';
import '../../presentation/bloc/achievement/achievement_bloc.dart';
import '../../presentation/bloc/flashcard/flashcard_bloc.dart';
import '../services/audio_service.dart';
import '../services/hive_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Services
  try {
    await HiveService.init();
  } catch (_) {
    // Silent fail or use a logger
  }
  
  final hiveService = HiveService();
  sl.registerLazySingleton(() => hiveService);
  sl.registerLazySingleton(() => ApiService());
  sl.registerLazySingleton(() => LanguageService());
  sl.registerLazySingleton(() => AudioService());

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<LanguageRepository>(() => LanguageRepositoryImpl(sl()));
  sl.registerLazySingleton<LessonRepository>(() => LessonRepositoryImpl(sl()));
  sl.registerLazySingleton<VocabularyRepository>(() => VocabularyRepositoryImpl(sl()));
  sl.registerLazySingleton<QuizRepository>(() => QuizRepositoryImpl(sl()));
  
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImpl(hiveService.getBox(HiveService.settingsBoxName)),
  );
  sl.registerLazySingleton<PhraseRepository>(() => PhraseRepositoryImpl(sl()));
  sl.registerLazySingleton<AchievementRepository>(() => AchievementRepositoryImpl(sl()));
  sl.registerLazySingleton<ProgressRepository>(() => ProgressRepositoryImpl(sl()));

  // NOTE: these two were previously never registered at all, which meant
  // opening the Grammar or Flashcards screen crashed immediately with a
  // "type is not registered" error from get_it.
  sl.registerLazySingleton<GrammarRepository>(
    () => GrammarRepositoryImpl(hiveService.getBox(HiveService.grammarBoxName)),
  );
  sl.registerLazySingleton<FlashcardRepository>(
    () => FlashcardRepositoryImpl(hiveService.getBox(HiveService.flashcardBoxName)),
  );

  // Blocs
  sl.registerFactory(() => AuthBloc(authRepository: sl()));
  sl.registerFactory(() => LanguageBloc(repository: sl(), settingsRepository: sl()));
  sl.registerLazySingleton(() => ThemeBloc(sl())..add(LoadTheme()));
  sl.registerFactory(() => QuizBloc(sl()));
  sl.registerFactory(() => LessonBloc(sl()));
  sl.registerFactory(() => VocabularyBloc(sl()));
  sl.registerFactory(() => SplashBloc(settingsRepository: sl(), authRepository: sl()));
  sl.registerFactory(() => PhraseBloc(sl()));
  sl.registerFactory(() => ProgressBloc(sl()));
  sl.registerFactory(() => AchievementBloc(sl()));
  sl.registerFactory(() => FlashcardBloc(sl()));
}
