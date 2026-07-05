import 'package:hive/hive.dart';

part 'language_model.g.dart';

@HiveType(typeId: 0)
class LanguageModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String languageName;
  @HiveField(2)
  final String? languageImage;

  LanguageModel({
    required this.id,
    required this.languageName,
    this.languageImage,
  });

  factory LanguageModel.fromJson(Map<String, dynamic> json) {
    return LanguageModel(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      languageName: json['language_name'] ?? "",
      languageImage: json['language_image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'language_name': languageName,
      'language_image': languageImage,
    };
  }
}
