// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'part_type.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PartTypeAdapter extends TypeAdapter<PartType> {
  @override
  final int typeId = 11;

  @override
  PartType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PartType.sideLeft;
      case 1:
        return PartType.sideRight;
      case 2:
        return PartType.top;
      case 3:
        return PartType.bottom;
      case 4:
        return PartType.shelf;
      case 5:
        return PartType.leg;
      case 6:
        return PartType.skirt;
      case 7:
        return PartType.tableTop;
      case 8:
        return PartType.sidePanel;
      case 9:
        return PartType.backPanel;
      case 10:
        return PartType.door;
      case 11:
        return PartType.other;
      default:
        return PartType.sideLeft;
    }
  }

  @override
  void write(BinaryWriter writer, PartType obj) {
    switch (obj) {
      case PartType.sideLeft:
        writer.writeByte(0);
        break;
      case PartType.sideRight:
        writer.writeByte(1);
        break;
      case PartType.top:
        writer.writeByte(2);
        break;
      case PartType.bottom:
        writer.writeByte(3);
        break;
      case PartType.shelf:
        writer.writeByte(4);
        break;
      case PartType.leg:
        writer.writeByte(5);
        break;
      case PartType.skirt:
        writer.writeByte(6);
        break;
      case PartType.tableTop:
        writer.writeByte(7);
        break;
      case PartType.sidePanel:
        writer.writeByte(8);
        break;
      case PartType.backPanel:
        writer.writeByte(9);
        break;
      case PartType.door:
        writer.writeByte(10);
        break;
      case PartType.other:
        writer.writeByte(11);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PartTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
