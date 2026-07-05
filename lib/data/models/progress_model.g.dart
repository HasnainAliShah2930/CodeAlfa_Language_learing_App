// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProgressModelAdapter extends TypeAdapter<ProgressModel> {
  @override
  final int typeId = 10;

  @override
  ProgressModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProgressModel(
      totalLessons: int.tryParse(fields[0]?.toString() ?? '0') ?? 0,
      completedLessons: int.tryParse(fields[1]?.toString() ?? '0') ?? 0,
      totalScore: int.tryParse(fields[2]?.toString() ?? '0') ?? 0,
      currentXP: int.tryParse(fields[3]?.toString() ?? '0') ?? 0,
      coins: int.tryParse(fields[4]?.toString() ?? '0') ?? 0,
      dailyGoalProgress: double.tryParse(fields[5]?.toString() ?? '0.0') ?? 0.0,
      weeklyActivity: (fields[6] as List?)?.cast<int>() ?? const [0, 0, 0, 0, 0, 0, 0],
      completedQuizzes: int.tryParse(fields[7]?.toString() ?? '0') ?? 0,
      wordsLearned: int.tryParse(fields[8]?.toString() ?? '0') ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, ProgressModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.totalLessons)
      ..writeByte(1)
      ..write(obj.completedLessons)
      ..writeByte(2)
      ..write(obj.totalScore)
      ..writeByte(3)
      ..write(obj.currentXP)
      ..writeByte(4)
      ..write(obj.coins)
      ..writeByte(5)
      ..write(obj.dailyGoalProgress)
      ..writeByte(6)
      ..write(obj.weeklyActivity)
      ..writeByte(7)
      ..write(obj.completedQuizzes)
      ..writeByte(8)
      ..write(obj.wordsLearned);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProgressModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
