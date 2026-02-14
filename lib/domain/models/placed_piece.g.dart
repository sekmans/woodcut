// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'placed_piece.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlacedPieceAdapter extends TypeAdapter<PlacedPiece> {
  @override
  final int typeId = 4;

  @override
  PlacedPiece read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PlacedPiece(
      partId: fields[0] as String,
      x: fields[1] as double,
      y: fields[2] as double,
      width: fields[3] as double,
      height: fields[4] as double,
      plateIndex: fields[5] as int,
      partType: fields[6] as PartType,
      isRotated: fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, PlacedPiece obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.partId)
      ..writeByte(1)
      ..write(obj.x)
      ..writeByte(2)
      ..write(obj.y)
      ..writeByte(3)
      ..write(obj.width)
      ..writeByte(4)
      ..write(obj.height)
      ..writeByte(5)
      ..write(obj.plateIndex)
      ..writeByte(6)
      ..write(obj.partType)
      ..writeByte(7)
      ..write(obj.isRotated);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlacedPieceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlacedPieceImpl _$$PlacedPieceImplFromJson(Map<String, dynamic> json) =>
    _$PlacedPieceImpl(
      partId: json['partId'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      plateIndex: (json['plateIndex'] as num).toInt(),
      partType: $enumDecode(_$PartTypeEnumMap, json['partType']),
      isRotated: json['isRotated'] as bool? ?? false,
    );

Map<String, dynamic> _$$PlacedPieceImplToJson(_$PlacedPieceImpl instance) =>
    <String, dynamic>{
      'partId': instance.partId,
      'x': instance.x,
      'y': instance.y,
      'width': instance.width,
      'height': instance.height,
      'plateIndex': instance.plateIndex,
      'partType': _$PartTypeEnumMap[instance.partType]!,
      'isRotated': instance.isRotated,
    };

const _$PartTypeEnumMap = {
  PartType.sideLeft: 'sideLeft',
  PartType.sideRight: 'sideRight',
  PartType.top: 'top',
  PartType.bottom: 'bottom',
  PartType.shelf: 'shelf',
  PartType.leg: 'leg',
  PartType.skirt: 'skirt',
  PartType.tableTop: 'tableTop',
  PartType.sidePanel: 'sidePanel',
  PartType.backPanel: 'backPanel',
  PartType.door: 'door',
  PartType.other: 'other',
};
