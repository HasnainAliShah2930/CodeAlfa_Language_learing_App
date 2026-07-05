import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/lesson_model.dart';
import 'vocabulary_screen.dart';
import 'quiz_play_screen.dart';

class LessonDetailScreen extends StatelessWidget {
  final LessonModel lesson;
  const LessonDetailScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.lessonTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(30),
                boxShadow: theme.brightness == Brightness.light ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ] : null,
              ),
              child: Column(
                children: [
                  Text(lesson.lessonLevel ?? "Beginner", 
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 16),
                  Text(lesson.lessonTitle, 
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displayLarge?.copyWith(fontSize: 24)),
                  const SizedBox(height: 12),
                  Text(
                    lesson.lessonDescription ?? "Explore fundamental language concepts in this lesson.",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => VocabularyScreen(lessonId: lesson.id)),
                      );
                    },
                    child: const Text('Start Learning'),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => QuizPlayScreen(lessonId: lesson.id)),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 56),
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('Take Lesson Quiz', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text('What will you learn?', 
                style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildBenefit(Icons.check_circle_outline, 'Essential Vocabulary'),
            _buildBenefit(Icons.check_circle_outline, 'Pronunciation Practice'),
            _buildBenefit(Icons.check_circle_outline, 'Interactive Quiz'),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefit(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.green, size: 24),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
