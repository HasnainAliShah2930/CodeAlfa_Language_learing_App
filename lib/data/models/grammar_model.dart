import 'package:hive/hive.dart';

part 'grammar_model.g.dart';

@HiveType(typeId: 7)
class GrammarModel extends HiveObject {
  @HiveField(0)
  final String id;
  @HiveField(1)
  final String languageId;
  @HiveField(2)
  final String title;
  @HiveField(3)
  final String explanation;
  @HiveField(4)
  final List<String> examples;
  @HiveField(5)
  final List<String> exercises;

  GrammarModel({
    required this.id,
    required this.languageId,
    required this.title,
    required this.explanation,
    required this.examples,
    required this.exercises,
  });
}
