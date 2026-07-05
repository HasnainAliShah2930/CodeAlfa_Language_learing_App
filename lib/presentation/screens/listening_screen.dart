import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../bloc/lesson/lesson_bloc.dart';

class ListeningScreen extends StatefulWidget {
  const ListeningScreen({super.key});

  @override
  State<ListeningScreen> createState() => _ListeningScreenState();
}

class _ListeningScreenState extends State<ListeningScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final languageId = sl<SettingsRepository>().getSelectedLanguageId();
    
    return BlocProvider(
      create: (context) => sl<LessonBloc>()..add(LoadLessons(languageId)),
      child: Scaffold(
        appBar: AppBar(title: const Text('Listening Lessons'), centerTitle: true),
        body: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Row(
                children: [
                  _buildFilterChip('All'),
                  _buildFilterChip('Beginner'),
                  _buildFilterChip('Intermediate'),
                  _buildFilterChip('Advanced'),
                ],
              ),
            ),
            Expanded(
              child: BlocBuilder<LessonBloc, LessonState>(
                builder: (context, state) {
                  if (state is LessonLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is LessonsLoaded) {
                    final filteredLessons = _selectedCategory == 'All' 
                      ? state.lessons 
                      : state.lessons.where((l) => l.lessonLevel == _selectedCategory).toList();

                    if (filteredLessons.isEmpty) {
                      return const Center(child: Text('No lessons found in this category.'));
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(24),
                      itemCount: filteredLessons.length,
                      itemBuilder: (context, index) {
                        final lesson = filteredLessons[index];
                        return _buildAudioItem(lesson.lessonTitle, lesson.lessonLevel ?? 'General');
                      },
                    );
                  }
                  if (state is LessonError) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedCategory == label;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (val) {
          setState(() => _selectedCategory = label);
        },
        selectedColor: AppColors.primary,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
      ),
    );
  }

  Widget _buildAudioItem(String title, String level) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.play_circle_filled, color: AppColors.primary, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(level, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
