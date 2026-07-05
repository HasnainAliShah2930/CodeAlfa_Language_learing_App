import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../core/services/audio_service.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../bloc/vocabulary/vocabulary_bloc.dart';

class VocabularyScreen extends StatelessWidget {
  final int? lessonId;
  const VocabularyScreen({super.key, this.lessonId});

  void _showAddWordDialog(BuildContext context, int id) {
    final wordController = TextEditingController();
    final meaningController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add to Vocabulary'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: wordController,
                decoration: const InputDecoration(labelText: 'Word/Phrase'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: meaningController,
                decoration: const InputDecoration(labelText: 'Meaning'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (wordController.text.isNotEmpty && meaningController.text.isNotEmpty) {
                  context.read<VocabularyBloc>().add(AddVocabularyItem(
                        lessonId: id,
                        word: wordController.text,
                        meaning: meaningController.text,
                      ));
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final id = lessonId ?? sl<SettingsRepository>().getLastActiveLessonId();

    return BlocProvider(
      create: (context) => sl<VocabularyBloc>()..add(LoadVocabulary(lessonId: id)),
      child: Scaffold(
        appBar: AppBar(title: const Text('Vocabulary')),
        body: BlocBuilder<VocabularyBloc, VocabularyState>(
          builder: (context, state) {
            if (state is VocabularyLoading) return const Center(child: CircularProgressIndicator());
            if (state is VocabularyLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.all(24),
                itemCount: state.filteredVocabulary.length,
                itemBuilder: (context, index) {
                  final vocab = state.filteredVocabulary[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: theme.brightness == Brightness.light ? [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)
                      ] : null,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                vocab.word, 
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold, 
                                )
                              ),
                              Text(vocab.meaning, style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => sl<AudioService>().speak(vocab.word),
                          icon: const Icon(Icons.volume_up, color: AppColors.primary),
                        ),
                      ],
                    ),
                  );
                },
              );
            }
            return const Center(child: Text("No vocabulary found"));
          },
        ),
        floatingActionButton: Builder(
          builder: (context) => FloatingActionButton(
            onPressed: () => _showAddWordDialog(context, id),
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.add, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
