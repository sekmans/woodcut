// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plate_layout.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PlateLayoutAdapter extends TypeAdapter<PlateLayout> {
  @override
  final int typeId = 6;

  @override
  PlateLayout read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PlateLayout(
      plateId: fields[0] as int,
      placedPieces: (fields[1] as List).cast<PlacedPiece>(),
      freeRectangles: (fields[2] as List).cast<Rectangle>(),
      usedArea: fields[3] as double,
      wasteArea: fields[4] as double,
      firezRectangles: (fields[5] as List).cast<Rectangle>(),
    );
  }

  @override
  void write(BinaryWriter writer, PlateLayout obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.plateId)
      ..writeByte(1)
      ..write(obj.placedPieces)
      ..writeByte(2)
      ..write(obj.freeRectangles)
      ..writeByte(3)
      ..write(obj.usedArea)
      ..writeByte(4)
      ..write(obj.wasteArea)
      ..writeByte(5)
      ..write(obj.firezRectangles);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlateLayoutAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlateLayoutImpl _$$PlateLayoutImplFromJson(Map<String, dynamic> json) =>
    _$PlateLayoutImpl(
      plateId: (json['plateId'] as num).toInt(),
      placedPieces: (json['placedPieces'] as List<dynamic>?)
              ?.map((e) => PlacedPiece.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      freeRectangles: (json['freeRectangles'] as List<dynamic>?)
              ?.map((e) => Rectangle.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      usedArea: (json['usedArea'] as num?)?.toDouble() ?? 0.0,
      wasteArea: (json['wasteArea'] as num?)?.toDouble() ?? 0.0,
      firezRectangles: (json['firezRectangles'] as List<dynamic>?)
              ?.map((e) => Rectangle.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$PlateLayoutImplToJson(_$PlateLayoutImpl instance) =>
    <String, dynamic>{
      'plateId': instance.plateId,
      'placedPieces': instance.placedPieces,
      'freeRectangles': instance.freeRectangles,
      'usedArea': instance.usedArea,
      'wasteArea': instance.wasteArea,
      'firezRectangles': instance.firezRectangles,
    };
