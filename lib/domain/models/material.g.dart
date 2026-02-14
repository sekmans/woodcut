// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'material.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MaterialAdapter extends TypeAdapter<Material> {
  @override
  final int typeId = 2;

  @override
  Material read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Material(
      thickness: fields[0] as double,
      grainDirection: fields[1] as GrainDirection,
      name: fields[2] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Material obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.thickness)
      ..writeByte(1)
      ..write(obj.grainDirection)
      ..writeByte(2)
      ..write(obj.name);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MaterialAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MaterialImpl _$$MaterialImplFromJson(Map<String, dynamic> json) =>
    _$MaterialImpl(
      thickness: (json['thickness'] as num).toDouble(),
      grainDirection:
          $enumDecode(_$GrainDirectionEnumMap, json['grainDirection']),
      name: json['name'] as String,
    );

Map<String, dynamic> _$$MaterialImplToJson(_$MaterialImpl instance) =>
    <String, dynamic>{
      'thickness': instance.thickness,
      'grainDirection': _$GrainDirectionEnumMap[instance.grainDirection]!,
      'name': instance.name,
    };

const _$GrainDirectionEnumMap = {
  GrainDirection.horizontal: 'horizontal',
  GrainDirection.vertical: 'vertical',
};
