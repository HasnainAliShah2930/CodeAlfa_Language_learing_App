import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../bloc/quiz/quiz_bloc.dart';
import 'quiz_play_screen.dart';

class QuizzesScreen extends StatelessWidget {
  const QuizzesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return BlocProvider(
      create: (context) => sl<QuizBloc>()..add(const LoadAllQuizzes()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Quizzes')),
        body: BlocBuilder<QuizBloc, QuizState>(
          builder: (context, state) {
            if (state is QuizLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is QuizzesLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: state.quizzes.length,
                itemBuilder: (context, index) {
                  final quiz = state.quizzes[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => QuizPlayScreen(lessonId: quiz.lessonId)),
                        );
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(20),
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
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Icon(Icons.quiz, color: Colors.orange),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(quiz.quizTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  Text('${quiz.totalQuestions} Questions • 5 mins', style: theme.textTheme.bodyMedium),
                                ],
                              ),
                            ),
                            const Column(
                              children: [
                                Text('80%', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.success)),
                                Text('Best Score', style: TextStyle(fontSize: 10, color: Colors.grey)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
            if (state is QuizError) {
              return Center(child: Text(state.message));
            }
            return const Center(child: Text("No quizzes found"));
          },
        ),
      ),
    );
  }
}
