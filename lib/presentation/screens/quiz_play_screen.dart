import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../core/services/audio_service.dart';
import '../bloc/quiz/quiz_bloc.dart';
import 'quiz_result_screen.dart';

class QuizPlayScreen extends StatefulWidget {
  final int lessonId;
  const QuizPlayScreen({super.key, required this.lessonId});

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  int? _selectedOption;

  void _playAudio(String text) {
    sl<AudioService>().speak(text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return BlocProvider(
      create: (context) => sl<QuizBloc>()..add(LoadQuizByLesson(widget.lessonId)),
      child: BlocConsumer<QuizBloc, QuizState>(
        listener: (context, state) {
          if (state is QuizLoaded && state.isFinished) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => QuizResultScreen(
                  score: state.score,
                  total: state.questions.length,
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is QuizLoading || state is QuizInitial) {
            return Scaffold(
              backgroundColor: theme.scaffoldBackgroundColor,
              body: const Center(child: CircularProgressIndicator())
            );
          }
          if (state is QuizLoaded) {
            final question = state.questions[state.currentQuestionIndex];
            final totalQuestions = state.questions.length;
            final progress = (state.currentQuestionIndex + 1) / totalQuestions;

            return Scaffold(
              appBar: AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
                title: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: theme.primaryColor.withValues(alpha: 0.1),
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Center(
                      child: Text(
                        '${state.currentQuestionIndex + 1} / $totalQuestions',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
              body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'What is the correct translation?',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 32),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              question.question,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            onPressed: () => _playAudio(question.question),
                            icon: const Icon(Icons.volume_up, color: AppColors.primary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                    _buildOption(theme, 0, question.option1),
                    _buildOption(theme, 1, question.option2),
                    _buildOption(theme, 2, question.option3),
                    _buildOption(theme, 3, question.option4),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: _selectedOption != null
                          ? () {
                              context.read<QuizBloc>().add(SubmitAnswer(_selectedOption!));
                              setState(() => _selectedOption = null);
                            }
                          : null,
                      child: const Text('Next Question'),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is QuizError) {
            return Scaffold(body: Center(child: Text(state.message)));
          }
          return const Scaffold();
        },
      ),
    );
  }

  Widget _buildOption(ThemeData theme, int index, String text) {
    final isSelected = _selectedOption == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        onTap: () => setState(() => _selectedOption = index),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : theme.cardColor,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isSelected ? AppColors.primary : (theme.brightness == Brightness.light ? Colors.grey.shade200 : Colors.grey.shade800),
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: isSelected ? AppColors.primary : Colors.grey.shade400),
                  color: isSelected ? AppColors.primary : Colors.transparent,
                ),
                child: Center(
                  child: Text(
                    String.fromCharCode(65 + index),
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey.shade600,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? AppColors.primary : (theme.brightness == Brightness.light ? Colors.black : Colors.white),
                  ),
                ),
              ),
              if (isSelected) const Icon(Icons.check_circle, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
