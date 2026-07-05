import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/di/injection_container.dart';
import '../../core/services/audio_service.dart';
import '../../data/models/flashcard_model.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../bloc/flashcard/flashcard_bloc.dart';

class FlashcardScreen extends StatefulWidget {
  final String? lessonId;
  const FlashcardScreen({super.key, this.lessonId});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  bool _isFlipped = false;
  int _currentIndex = 0;

  void _showAddCardDialog(BuildContext context, String lessonId) {
    final questionController = TextEditingController();
    final answerController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Flashcard'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(labelText: 'Word (Front)'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: answerController,
                decoration: const InputDecoration(labelText: 'Meaning (Back)'),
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
                if (questionController.text.isNotEmpty && answerController.text.isNotEmpty) {
                  final newCard = FlashcardModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    lessonId: lessonId,
                    question: questionController.text,
                    answer: answerController.text,
                    translation: answerController.text,
                    pronunciation: '',
                  );
                  context.read<FlashcardBloc>().add(AddFlashcard(newCard));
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
    final lessonId = widget.lessonId ??
        sl<SettingsRepository>().getLastActiveLessonId().toString();

    return BlocProvider(
      create: (context) => sl<FlashcardBloc>()..add(LoadFlashcards(lessonId)),
      child: BlocBuilder<FlashcardBloc, FlashcardState>(
        builder: (context, state) {
          if (state is FlashcardLoading || state is FlashcardInitial) {
            return Scaffold(
              backgroundColor: theme.scaffoldBackgroundColor,
              body: const Center(child: CircularProgressIndicator()),
            );
          }
          if (state is FlashcardsLoaded) {
            final cards = state.flashcards;
            if (cards.isEmpty) {
              return Scaffold(
                backgroundColor: theme.scaffoldBackgroundColor,
                appBar: AppBar(title: const Text('Flashcards')),
                body: const Center(child: Text('No flashcards available')),
                floatingActionButton: FloatingActionButton(
                  onPressed: () => _showAddCardDialog(context, lessonId),
                  backgroundColor: AppColors.primary,
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              );
            }

            final currentCard = cards[_currentIndex];

            return Scaffold(
              backgroundColor: theme.scaffoldBackgroundColor,
              appBar: AppBar(
                title: const Text('Flashcards'),
              ),
              body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    LinearProgressIndicator(
                      value: (_currentIndex + 1) / cards.length,
                      backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_currentIndex + 1} / ${cards.length}', 
                      style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey)
                    ),
                    const SizedBox(height: 40),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isFlipped = !_isFlipped),
                        child: TweenAnimationBuilder(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                          tween: Tween<double>(begin: 0, end: _isFlipped ? 180 : 0),
                          builder: (context, double value, child) {
                            return Transform(
                              transform: Matrix4.identity()
                                ..setEntry(3, 2, 0.001)
                                ..rotateY(value * (3.1415927 / 180)),
                              alignment: Alignment.center,
                              child: value < 90
                                  ? _buildCardSide(
                                      theme,
                                      currentCard.question,
                                      'Word',
                                      false,
                                    )
                                  : Transform(
                                      transform: Matrix4.identity()..rotateY(3.1415927),
                                      alignment: Alignment.center,
                                      child: _buildCardSide(
                                        theme,
                                        currentCard.answer,
                                        'Meaning',
                                        true,
                                      ),
                                    ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildActionBtn(Icons.close, Colors.red, () => _nextCard(cards.length)),
                        _buildActionBtn(Icons.check, Colors.green, () => _nextCard(cards.length)),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () => _showAddCardDialog(context, lessonId),
                backgroundColor: AppColors.primary,
                child: const Icon(Icons.add, color: Colors.white),
              ),
            );
          }
          return Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            body: const Center(child: Text('Error loading flashcards'))
          );
        },
      ),
    );
  }

  void _nextCard(int total) {
    setState(() {
      _isFlipped = false;
      _currentIndex = (_currentIndex + 1) % total;
    });
  }

  Widget _buildActionBtn(IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 30),
      ),
    );
  }

  Widget _buildCardSide(ThemeData theme, String text, String subtitle, bool isBack) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: theme.brightness == Brightness.light ? [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ] : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            subtitle,
            style: TextStyle(
              color: AppColors.primary.withValues(alpha: 0.5),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: text.length > 20 ? 28 : 40,
                fontWeight: FontWeight.bold,
                color: theme.brightness == Brightness.light ? Colors.black : Colors.white,
              ),
            ),
          ),
          if (isBack) ...[
            const SizedBox(height: 20),
            IconButton(
              onPressed: () => sl<AudioService>().speak(text),
              icon: const Icon(Icons.volume_up, color: AppColors.primary, size: 32),
            ),
          ],
        ],
      ),
    );
  }
}
