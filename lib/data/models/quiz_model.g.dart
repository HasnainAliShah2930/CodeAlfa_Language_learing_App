// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuestionModelAdapter extends TypeAdapter<QuestionModel> {
  @override
  final int typeId = 3;

  @override
  QuestionModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuestionModel(
      id: int.tryParse(fields[0]?.toString() ?? '0') ?? 0,
      quizId: int.tryParse(fields[1]?.toString() ?? '0') ?? 0,
      question: fields[2]?.toString() ?? "",
      option1: fields[3]?.toString() ?? "",
      option2: fields[4]?.toString() ?? "",
      option3: fields[5]?.toString() ?? "",
      option4: fields[6]?.toString() ?? "",
      correctAnswer: int.tryParse(fields[7]?.toString() ?? '0') ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, QuestionModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.quizId)
      ..writeByte(2)
      ..write(obj.question)
      ..writeByte(3)
      ..write(obj.option1)
      ..writeByte(4)
      ..write(obj.option2)
      ..writeByte(5)
      ..write(obj.option3)
      ..writeByte(6)
      ..write(obj.option4)
      ..writeByte(7)
      ..write(obj.correctAnswer);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuestionModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class QuizModelAdapter extends TypeAdapter<QuizModel> {
  @override
  final int typeId = 4;

  @override
  QuizModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuizModel(
      id: int.tryParse(fields[0]?.toString() ?? '0') ?? 0,
      lessonId: int.tryParse(fields[1]?.toString() ?? '0') ?? 0,
      quizTitle: fields[2]?.toString() ?? "",
      totalQuestions: int.tryParse(fields[3]?.toString() ?? '0') ?? 0,
      questions: (fields[4] as List?)?.cast<QuestionModel>() ?? const [],
    );
  }

  @override
  void write(BinaryWriter writer, QuizModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.lessonId)
      ..writeByte(2)
      ..write(obj.quizTitle)
      ..writeByte(3)
      ..write(obj.totalQuestions)
      ..writeByte(4)
      ..write(obj.questions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuizModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
