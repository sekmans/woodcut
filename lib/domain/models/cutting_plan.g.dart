// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cutting_plan.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CuttingPlanAdapter extends TypeAdapter<CuttingPlan> {
  @override
  final int typeId = 7;

  @override
  CuttingPlan read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CuttingPlan(
      plates: (fields[0] as List).cast<PlateLayout>(),
      totalPlatesUsed: fields[1] as int,
      totalPartsArea: fields[2] as double,
      totalPlateArea: fields[3] as double,
      totalWasteArea: fields[4] as double,
      wastePercentage: fields[5] as double,
      efficiency: fields[6] as double,
      totalCost: fields[7] as double,
      unplacedParts: (fields[8] as List).cast<Part>(),
    );
  }

  @override
  void write(BinaryWriter writer, CuttingPlan obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.plates)
      ..writeByte(1)
      ..write(obj.totalPlatesUsed)
      ..writeByte(2)
      ..write(obj.totalPartsArea)
      ..writeByte(3)
      ..write(obj.totalPlateArea)
      ..writeByte(4)
      ..write(obj.totalWasteArea)
      ..writeByte(5)
      ..write(obj.wastePercentage)
      ..writeByte(6)
      ..write(obj.efficiency)
      ..writeByte(7)
      ..write(obj.totalCost)
      ..writeByte(8)
      ..write(obj.unplacedParts);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CuttingPlanAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CuttingPlanImpl _$$CuttingPlanImplFromJson(Map<String, dynamic> json) =>
    _$CuttingPlanImpl(
      plates: (json['plates'] as List<dynamic>)
          .map((e) => PlateLayout.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalPlatesUsed: (json['totalPlatesUsed'] as num).toInt(),
      totalPartsArea: (json['totalPartsArea'] as num).toDouble(),
      totalPlateArea: (json['totalPlateArea'] as num).toDouble(),
      totalWasteArea: (json['totalWasteArea'] as num).toDouble(),
      wastePercentage: (json['wastePercentage'] as num).toDouble(),
      efficiency: (json['efficiency'] as num).toDouble(),
      totalCost: (json['totalCost'] as num).toDouble(),
      unplacedParts: (json['unplacedParts'] as List<dynamic>?)
              ?.map((e) => Part.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CuttingPlanImplToJson(_$CuttingPlanImpl instance) =>
    <String, dynamic>{
      'plates': instance.plates,
      'totalPlatesUsed': instance.totalPlatesUsed,
      'totalPartsArea': instance.totalPartsArea,
      'totalPlateArea': instance.totalPlateArea,
      'totalWasteArea': instance.totalWasteArea,
      'wastePercentage': instance.wastePercentage,
      'efficiency': instance.efficiency,
      'totalCost': instance.totalCost,
      'unplacedParts': instance.unplacedParts,
    };
