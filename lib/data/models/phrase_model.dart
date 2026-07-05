import 'package:hive/hive.dart';

part 'phrase_model.g.dart';

@HiveType(typeId: 6)
class PhraseModel extends HiveObject {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final int languageId;
  @HiveField(2)
  final String phrase;
  @HiveField(3)
  final String translation;
  @HiveField(4)
  final String? audioUrl;
  @HiveField(5)
  final bool isFavorite;

  PhraseModel({
    required this.id,
    required this.languageId,
    required this.phrase,
    required this.translation,
    this.audioUrl,
    this.isFavorite = false,
  });

  factory PhraseModel.fromJson(Map<String, dynamic> json) {
    return PhraseModel(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      languageId: int.tryParse(json['language_id']?.toString() ?? '0') ?? 0,
      phrase: json['phrase'] ?? "",
      translation: json['translation'] ?? "",
      audioUrl: json['audio_url'],
      isFavorite: json['is_favorite'] == 1 || json['is_favorite'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'language_id': languageId,
      'phrase': phrase,
      'translation': translation,
      'audio_url': audioUrl,
      'is_favorite': isFavorite,
    };
  }
}
