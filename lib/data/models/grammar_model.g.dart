// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grammar_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GrammarModelAdapter extends TypeAdapter<GrammarModel> {
  @override
  final int typeId = 7;

  @override
  GrammarModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return GrammarModel(
      id: fields[0]?.toString() ?? "",
      languageId: fields[1]?.toString() ?? "",
      title: fields[2]?.toString() ?? "",
      explanation: fields[3]?.toString() ?? "",
      examples: (fields[4] as List?)?.cast<String>() ?? const [],
      exercises: (fields[5] as List?)?.cast<String>() ?? const [],
    );
  }

  @override
  void write(BinaryWriter writer, GrammarModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.languageId)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.explanation)
      ..writeByte(4)
      ..write(obj.examples)
      ..writeByte(5)
      ..write(obj.exercises);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GrammarModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
