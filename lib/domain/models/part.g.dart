// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'part.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PartAdapter extends TypeAdapter<Part> {
  @override
  final int typeId = 1;

  @override
  Part read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Part(
      id: fields[1] as String,
      name: fields[14] as String?,
      type: fields[2] as PartType,
      originalWidth: fields[3] as double,
      originalHeight: fields[4] as double,
      finalWidth: fields[5] as double,
      finalHeight: fields[6] as double,
      quantity: fields[7] as int,
      grainDirection: fields[8] as GrainDirection,
      isRotated: fields[9] as bool,
      topEdge: fields[10] as bool,
      bottomEdge: fields[11] as bool,
      leftEdge: fields[12] as bool,
      rightEdge: fields[13] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Part obj) {
    writer
      ..writeByte(14)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(14)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.type)
      ..writeByte(3)
      ..write(obj.originalWidth)
      ..writeByte(4)
      ..write(obj.originalHeight)
      ..writeByte(5)
      ..write(obj.finalWidth)
      ..writeByte(6)
      ..write(obj.finalHeight)
      ..writeByte(7)
      ..write(obj.quantity)
      ..writeByte(8)
      ..write(obj.grainDirection)
      ..writeByte(9)
      ..write(obj.isRotated)
      ..writeByte(10)
      ..write(obj.topEdge)
      ..writeByte(11)
      ..write(obj.bottomEdge)
      ..writeByte(12)
      ..write(obj.leftEdge)
      ..writeByte(13)
      ..write(obj.rightEdge);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PartAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PartImpl _$$PartImplFromJson(Map<String, dynamic> json) => _$PartImpl(
      id: json['id'] as String,
      name: json['name'] as String?,
      type: $enumDecode(_$PartTypeEnumMap, json['type']),
      originalWidth: (json['originalWidth'] as num).toDouble(),
      originalHeight: (json['originalHeight'] as num).toDouble(),
      finalWidth: (json['finalWidth'] as num).toDouble(),
      finalHeight: (json['finalHeight'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
      grainDirection:
          $enumDecode(_$GrainDirectionEnumMap, json['grainDirection']),
      isRotated: json['isRotated'] as bool? ?? false,
      topEdge: json['topEdge'] as bool? ?? false,
      bottomEdge: json['bottomEdge'] as bool? ?? false,
      leftEdge: json['leftEdge'] as bool? ?? false,
      rightEdge: json['rightEdge'] as bool? ?? false,
    );

Map<String, dynamic> _$$PartImplToJson(_$PartImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$PartTypeEnumMap[instance.type]!,
      'originalWidth': instance.originalWidth,
      'originalHeight': instance.originalHeight,
      'finalWidth': instance.finalWidth,
      'finalHeight': instance.finalHeight,
      'quantity': instance.quantity,
      'grainDirection': _$GrainDirectionEnumMap[instance.grainDirection]!,
      'isRotated': instance.isRotated,
      'topEdge': instance.topEdge,
      'bottomEdge': instance.bottomEdge,
      'leftEdge': instance.leftEdge,
      'rightEdge': instance.rightEdge,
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

const _$GrainDirectionEnumMap = {
  GrainDirection.horizontal: 'horizontal',
  GrainDirection.vertical: 'vertical',
};
