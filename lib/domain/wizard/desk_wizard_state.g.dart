// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'desk_wizard_state.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeskWizardStateImpl _$$DeskWizardStateImplFromJson(
        Map<String, dynamic> json) =>
    _$DeskWizardStateImpl(
      currentStep: (json['currentStep'] as num?)?.toInt() ?? 0,
      userType: $enumDecodeNullable(_$DeskUserTypeEnumMap, json['userType']),
      layout: $enumDecodeNullable(_$DeskLayoutEnumMap, json['layout']),
      dimensions: json['dimensions'] == null
          ? const Dimensions()
          : Dimensions.fromJson(json['dimensions'] as Map<String, dynamic>),
      wantsDrawers: json['wantsDrawers'] as bool? ?? false,
      material: $enumDecodeNullable(_$MaterialTierEnumMap, json['material']) ??
          MaterialTier.standard,
      warnings: (json['warnings'] as List<dynamic>?)
              ?.map(
                  (e) => ValidationWarning.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      generatedRecipe: json['generatedRecipe'] == null
          ? null
          : DeskRecipe.fromJson(
              json['generatedRecipe'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$DeskWizardStateImplToJson(
        _$DeskWizardStateImpl instance) =>
    <String, dynamic>{
      'currentStep': instance.currentStep,
      'userType': _$DeskUserTypeEnumMap[instance.userType],
      'layout': _$DeskLayoutEnumMap[instance.layout],
      'dimensions': instance.dimensions,
      'wantsDrawers': instance.wantsDrawers,
      'material': _$MaterialTierEnumMap[instance.material]!,
      'warnings': instance.warnings,
      'generatedRecipe': instance.generatedRecipe,
    };

const _$DeskUserTypeEnumMap = {
  DeskUserType.gamer: 'gamer',
  DeskUserType.student: 'student',
  DeskUserType.child: 'child',
  DeskUserType.office: 'office',
};

const _$DeskLayoutEnumMap = {
  DeskLayout.straight: 'straight',
  DeskLayout.lShape: 'lShape',
};

const _$MaterialTierEnumMap = {
  MaterialTier.economy: 'economy',
  MaterialTier.standard: 'standard',
  MaterialTier.premium: 'premium',
};

_$DimensionsImpl _$$DimensionsImplFromJson(Map<String, dynamic> json) =>
    _$DimensionsImpl(
      width: (json['width'] as num?)?.toInt() ?? 120,
      depth: (json['depth'] as num?)?.toInt() ?? 60,
      height: (json['height'] as num?)?.toInt() ?? 75,
      secondaryWidth: (json['secondaryWidth'] as num?)?.toInt() ?? null,
    );

Map<String, dynamic> _$$DimensionsImplToJson(_$DimensionsImpl instance) =>
    <String, dynamic>{
      'width': instance.width,
      'depth': instance.depth,
      'height': instance.height,
      'secondaryWidth': instance.secondaryWidth,
    };

_$ValidationWarningImpl _$$ValidationWarningImplFromJson(
        Map<String, dynamic> json) =>
    _$ValidationWarningImpl(
      type: $enumDecode(_$WarningTypeEnumMap, json['type']),
      message: json['message'] as String,
      suggestion: json['suggestion'] as String?,
    );

Map<String, dynamic> _$$ValidationWarningImplToJson(
        _$ValidationWarningImpl instance) =>
    <String, dynamic>{
      'type': _$WarningTypeEnumMap[instance.type]!,
      'message': instance.message,
      'suggestion': instance.suggestion,
    };

const _$WarningTypeEnumMap = {
  WarningType.saggingRisk: 'saggingRisk',
  WarningType.tooSmall: 'tooSmall',
  WarningType.materialMismatch: 'materialMismatch',
  WarningType.structuralIssue: 'structuralIssue',
};
