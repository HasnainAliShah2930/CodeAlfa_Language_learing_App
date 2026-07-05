import 'package:hive/hive.dart';

part 'flashcard_model.g.dart';

@HiveType(typeId: 8)
class FlashcardModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String lessonId;
  @HiveField(2)
  final String question;
  @HiveField(3)
  final String answer;
  @HiveField(4)
  final String translation;
  @HiveField(5)
  final String pronunciation;
  @HiveField(6)
  final String difficulty;
  @HiveField(7)
  final bool isFavorite;

  FlashcardModel({
    required this.id,
    required this.lessonId,
    required this.question,
    required this.answer,
    required this.translation,
    required this.pronunciation,
    this.difficulty = 'Easy',
    this.isFavorite = false,
  });
}
