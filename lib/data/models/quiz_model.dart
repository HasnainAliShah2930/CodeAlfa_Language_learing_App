import 'package:hive/hive.dart';

part 'quiz_model.g.dart';

@HiveType(typeId: 3)
class QuestionModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final int quizId;
  @HiveField(2)
  final String question;
  @HiveField(3)
  final String option1;
  @HiveField(4)
  final String option2;
  @HiveField(5)
  final String option3;
  @HiveField(6)
  final String option4;
  @HiveField(7)
  final int correctAnswer;

  QuestionModel({
    required this.id,
    required this.quizId,
    required this.question,
    required this.option1,
    required this.option2,
    required this.option3,
    required this.option4,
    required this.correctAnswer,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      quizId: int.tryParse(json['quiz_id']?.toString() ?? '0') ?? 0,
      question: json['question'] ?? "",
      option1: json['option1'] ?? "",
      option2: json['option2'] ?? "",
      option3: json['option3'] ?? "",
      option4: json['option4'] ?? "",
      correctAnswer: int.tryParse(json['correct_answer']?.toString() ?? '0') ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'quiz_id': quizId,
      'question': question,
      'option1': option1,
      'option2': option2,
      'option3': option3,
      'option4': option4,
      'correct_answer': correctAnswer,
    };
  }
}

@HiveType(typeId: 4)
class QuizModel {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final int lessonId;
  @HiveField(2)
  final String quizTitle;
  @HiveField(3)
  final int totalQuestions;
  @HiveField(4)
  final List<QuestionModel> questions;

  QuizModel({
    required this.id,
    required this.lessonId,
    required this.quizTitle,
    this.totalQuestions = 0,
    this.questions = const [],
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      lessonId: int.tryParse(json['lesson_id']?.toString() ?? '0') ?? 0,
      quizTitle: json['quiz_title'] ?? "",
      totalQuestions: int.tryParse(json['total_questions']?.toString() ?? '0') ?? 0,
      questions: json['questions'] != null 
        ? (json['questions'] as List).map((i) => QuestionModel.fromJson(i)).toList()
        : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'lesson_id': lessonId,
      'quiz_title': quizTitle,
      'total_questions': totalQuestions,
      'questions': questions.map((q) => q.toJson()).toList(),
    };
  }
}
