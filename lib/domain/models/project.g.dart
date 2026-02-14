// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProjectAdapter extends TypeAdapter<Project> {
  @override
  final int typeId = 0;

  @override
  Project read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Project(
      id: fields[0] as String,
      name: fields[1] as String,
      externalWidth: fields[2] as double,
      externalHeight: fields[3] as double,
      externalDepth: fields[4] as double,
      shelfCount: fields[5] as int,
      material: fields[6] as Material,
      plate: fields[7] as Plate,
      sawKerf: fields[8] as double,
      parts: (fields[9] as List).cast<Part>(),
      cuttingPlan: fields[10] as CuttingPlan?,
      createdAt: fields[11] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Project obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.externalWidth)
      ..writeByte(3)
      ..write(obj.externalHeight)
      ..writeByte(4)
      ..write(obj.externalDepth)
      ..writeByte(5)
      ..write(obj.shelfCount)
      ..writeByte(6)
      ..write(obj.material)
      ..writeByte(7)
      ..write(obj.plate)
      ..writeByte(8)
      ..write(obj.sawKerf)
      ..writeByte(9)
      ..write(obj.parts)
      ..writeByte(10)
      ..write(obj.cuttingPlan)
      ..writeByte(11)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProjectAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProjectImpl _$$ProjectImplFromJson(Map<String, dynamic> json) =>
    _$ProjectImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? 'Yeni Raf',
      externalWidth: (json['externalWidth'] as num).toDouble(),
      externalHeight: (json['externalHeight'] as num).toDouble(),
      externalDepth: (json['externalDepth'] as num).toDouble(),
      shelfCount: (json['shelfCount'] as num).toInt(),
      material: Material.fromJson(json['material'] as Map<String, dynamic>),
      plate: Plate.fromJson(json['plate'] as Map<String, dynamic>),
      sawKerf: (json['sawKerf'] as num).toDouble(),
      parts: (json['parts'] as List<dynamic>?)
              ?.map((e) => Part.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      cuttingPlan: json['cuttingPlan'] == null
          ? null
          : CuttingPlan.fromJson(json['cuttingPlan'] as Map<String, dynamic>),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ProjectImplToJson(_$ProjectImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'externalWidth': instance.externalWidth,
      'externalHeight': instance.externalHeight,
      'externalDepth': instance.externalDepth,
      'shelfCount': instance.shelfCount,
      'material': instance.material,
      'plate': instance.plate,
      'sawKerf': instance.sawKerf,
      'parts': instance.parts,
      'cuttingPlan': instance.cuttingPlan,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
