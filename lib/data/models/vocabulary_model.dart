import 'package:hive/hive.dart';

part 'vocabulary_model.g.dart';

@HiveType(typeId: 2)
class VocabularyModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final int lessonId;
  @HiveField(2)
  final String word;
  @HiveField(3)
  final String meaning;
  @HiveField(4)
  final String? pronunciation;
  @HiveField(5)
  final String? audioUrl;
  @HiveField(6)
  final bool isFavorite;
  @HiveField(7)
  final String category;

  VocabularyModel({
    required this.id,
    required this.lessonId,
    required this.word,
    required this.meaning,
    this.pronunciation,
    this.audioUrl,
    this.isFavorite = false,
    this.category = 'All',
  });

  factory VocabularyModel.fromJson(Map<String, dynamic> json) {
    return VocabularyModel(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      lessonId: int.tryParse(json['lesson_id']?.toString() ?? '0') ?? 0,
      word: json['word'] ?? "",
      meaning: json['meaning'] ?? "",
      pronunciation: json['pronunciation'],
      audioUrl: json['audio_url'],
      isFavorite: json['is_favorite'] == 1 || json['is_favorite'] == true,
      category: json['category'] ?? "All",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'lesson_id': lessonId,
      'word': word,
      'meaning': meaning,
      'pronunciation': pronunciation,
      'audio_url': audioUrl,
      'is_favorite': isFavorite,
      'category': category,
    };
  }
}
