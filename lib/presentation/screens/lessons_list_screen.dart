import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../bloc/lesson/lesson_bloc.dart';
import 'lesson_detail_screen.dart';
import 'quiz_play_screen.dart';
import '../../data/repositories/settings_repository_impl.dart';

class LessonsListScreen extends StatelessWidget {
  const LessonsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final languageId = sl<SettingsRepository>().getSelectedLanguageId();
    
    return BlocProvider(
      create: (context) => sl<LessonBloc>()..add(LoadLessons(languageId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Lessons'),
        ),
        body: BlocBuilder<LessonBloc, LessonState>(
          builder: (context, state) {
            if (state is LessonLoading) return const Center(child: CircularProgressIndicator());
            if (state is LessonsLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: state.lessons.length,
                itemBuilder: (context, index) {
                  final lesson = state.lessons[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: theme.brightness == Brightness.light ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ] : null,
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          leading: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Icon(Icons.menu_book, color: AppColors.primary),
                          ),
                          title: Text(lesson.lessonTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(lesson.lessonLevel ?? "Beginner", style: theme.textTheme.bodyMedium),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => LessonDetailScreen(lesson: lesson)),
                            );
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
                          child: Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => QuizPlayScreen(lessonId: lesson.id)),
                                    );
                                  },
                                  icon: const Icon(Icons.quiz_outlined, size: 18),
                                  label: const Text('Take Quiz', style: TextStyle(fontSize: 12)),
                                  style: OutlinedButton.styleFrom(
                                    minimumSize: const Size(0, 36),
                                    side: BorderSide(color: AppColors.primary.withValues(alpha: 0.5)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            if (state is LessonError) return Center(child: Text(state.message));
            return const Center(child: Text("No lessons found"));
          },
        ),
      ),
    );
  }
}
