// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class LessonModelAdapter extends TypeAdapter<LessonModel> {
  @override
  final int typeId = 1;

  @override
  LessonModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LessonModel(
      id: int.tryParse(fields[0]?.toString() ?? '0') ?? 0,
      languageId: int.tryParse(fields[1]?.toString() ?? '0') ?? 0,
      lessonTitle: fields[2]?.toString() ?? "",
      lessonDescription: fields[3]?.toString(),
      lessonLevel: fields[4]?.toString(),
      lessonVideo: fields[5]?.toString(),
      progress: double.tryParse(fields[6]?.toString() ?? '0.0') ?? 0.0,
      isCompleted: fields[7] == true || fields[7] == 1,
    );
  }

  @override
  void write(BinaryWriter writer, LessonModel obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.languageId)
      ..writeByte(2)
      ..write(obj.lessonTitle)
      ..writeByte(3)
      ..write(obj.lessonDescription)
      ..writeByte(4)
      ..write(obj.lessonLevel)
      ..writeByte(5)
      ..write(obj.lessonVideo)
      ..writeByte(6)
      ..write(obj.progress)
      ..writeByte(7)
      ..write(obj.isCompleted);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LessonModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
