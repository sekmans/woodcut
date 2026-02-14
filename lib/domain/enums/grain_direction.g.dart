// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grain_direction.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class GrainDirectionAdapter extends TypeAdapter<GrainDirection> {
  @override
  final int typeId = 10;

  @override
  GrainDirection read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return GrainDirection.horizontal;
      case 1:
        return GrainDirection.vertical;
      default:
        return GrainDirection.horizontal;
    }
  }

  @override
  void write(BinaryWriter writer, GrainDirection obj) {
    switch (obj) {
      case GrainDirection.horizontal:
        writer.writeByte(0);
        break;
      case GrainDirection.vertical:
        writer.writeByte(1);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GrainDirectionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
