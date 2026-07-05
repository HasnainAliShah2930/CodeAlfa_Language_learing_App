// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phrase_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PhraseModelAdapter extends TypeAdapter<PhraseModel> {
  @override
  final int typeId = 6;

  @override
  PhraseModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PhraseModel(
      id: int.tryParse(fields[0]?.toString() ?? '0') ?? 0,
      languageId: int.tryParse(fields[1]?.toString() ?? '0') ?? 0,
      phrase: fields[2]?.toString() ?? "",
      translation: fields[3]?.toString() ?? "",
      audioUrl: fields[4]?.toString(),
      isFavorite: fields[5] == true || fields[5] == 1,
    );
  }

  @override
  void write(BinaryWriter writer, PhraseModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.languageId)
      ..writeByte(2)
      ..write(obj.phrase)
      ..writeByte(3)
      ..write(obj.translation)
      ..writeByte(4)
      ..write(obj.audioUrl)
      ..writeByte(5)
      ..write(obj.isFavorite);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PhraseModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
