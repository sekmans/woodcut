// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plate.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlateAdapter extends TypeAdapter<Plate> {
  @override
  final int typeId = 3;

  @override
  Plate read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Plate(
      width: fields[0] as double,
      height: fields[1] as double,
      grainDirection: fields[2] as GrainDirection,
      pricePerPlate: fields[3] as double,
    );
  }

  @override
  void write(BinaryWriter writer, Plate obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.width)
      ..writeByte(1)
      ..write(obj.height)
      ..writeByte(2)
      ..write(obj.grainDirection)
      ..writeByte(3)
      ..write(obj.pricePerPlate);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlateAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlateImpl _$$PlateImplFromJson(Map<String, dynamic> json) => _$PlateImpl(
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      grainDirection:
          $enumDecode(_$GrainDirectionEnumMap, json['grainDirection']),
      pricePerPlate: (json['pricePerPlate'] as num).toDouble(),
    );

Map<String, dynamic> _$$PlateImplToJson(_$PlateImpl instance) =>
    <String, dynamic>{
      'width': instance.width,
      'height': instance.height,
      'grainDirection': _$GrainDirectionEnumMap[instance.grainDirection]!,
      'pricePerPlate': instance.pricePerPlate,
    };

const _$GrainDirectionEnumMap = {
  GrainDirection.horizontal: 'horizontal',
  GrainDirection.vertical: 'vertical',
};
