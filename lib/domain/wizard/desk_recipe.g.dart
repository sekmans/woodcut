// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'desk_recipe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeskRecipeImpl _$$DeskRecipeImplFromJson(Map<String, dynamic> json) =>
    _$DeskRecipeImpl(
      id: json['id'] as String,
      parts: (json['parts'] as List<dynamic>)
          .map((e) => WizardPart.fromJson(e as Map<String, dynamic>))
          .toList(),
      hardware: HardwareList.fromJson(json['hardware'] as Map<String, dynamic>),
      warnings: (json['warnings'] as List<dynamic>)
          .map((e) => ValidationWarning.fromJson(e as Map<String, dynamic>))
          .toList(),
      estimate: CostEstimate.fromJson(json['estimate'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$DeskRecipeImplToJson(_$DeskRecipeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parts': instance.parts,
      'hardware': instance.hardware,
      'warnings': instance.warnings,
      'estimate': instance.estimate,
      'createdAt': instance.createdAt.toIso8601String(),
    };

_$WizardPartImpl _$$WizardPartImplFromJson(Map<String, dynamic> json) =>
    _$WizardPartImpl(
      name: json['name'] as String,
      width: (json['width'] as num).toInt(),
      length: (json['length'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
      material: $enumDecode(_$MaterialTierEnumMap, json['material']),
      needsEdgeBanding: json['needsEdgeBanding'] as bool? ?? false,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$WizardPartImplToJson(_$WizardPartImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'width': instance.width,
      'length': instance.length,
      'quantity': instance.quantity,
      'material': _$MaterialTierEnumMap[instance.material]!,
      'needsEdgeBanding': instance.needsEdgeBanding,
      'notes': instance.notes,
    };

const _$MaterialTierEnumMap = {
  MaterialTier.economy: 'economy',
  MaterialTier.standard: 'standard',
  MaterialTier.premium: 'premium',
};

_$HardwareListImpl _$$HardwareListImplFromJson(Map<String, dynamic> json) =>
    _$HardwareListImpl(
      screws4x50: (json['screws4x50'] as num?)?.toInt() ?? 0,
      lBrackets: (json['lBrackets'] as num?)?.toInt() ?? 0,
      edgeBandingMeters: (json['edgeBandingMeters'] as num?)?.toDouble() ?? 0.0,
      additionalItems: (json['additionalItems'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$HardwareListImplToJson(_$HardwareListImpl instance) =>
    <String, dynamic>{
      'screws4x50': instance.screws4x50,
      'lBrackets': instance.lBrackets,
      'edgeBandingMeters': instance.edgeBandingMeters,
      'additionalItems': instance.additionalItems,
    };

_$CostEstimateImpl _$$CostEstimateImplFromJson(Map<String, dynamic> json) =>
    _$CostEstimateImpl(
      totalCost: (json['totalCost'] as num).toDouble(),
      materialCost: (json['materialCost'] as num).toDouble(),
      laborCost: (json['laborCost'] as num).toDouble(),
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$$CostEstimateImplToJson(_$CostEstimateImpl instance) =>
    <String, dynamic>{
      'totalCost': instance.totalCost,
      'materialCost': instance.materialCost,
      'laborCost': instance.laborCost,
      'currency': instance.currency,
    };
