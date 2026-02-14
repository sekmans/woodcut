import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';
import 'desk_wizard_state.dart';

part 'desk_recipe.freezed.dart';
part 'desk_recipe.g.dart';

@freezed
class DeskRecipe with _$DeskRecipe {
  const factory DeskRecipe({
    required String id, // UUID
    required List<WizardPart> parts,
    required HardwareList hardware,
    required List<ValidationWarning> warnings,
    required CostEstimate estimate,
    required DateTime createdAt,
  }) = _DeskRecipe;

  factory DeskRecipe.fromJson(Map<String, dynamic> json) =>
      _$DeskRecipeFromJson(json);
}

/// "Part" adı proje genelinde çakışabileceği için "WizardPart" olarak isimlendirdik.
@freezed
class WizardPart with _$WizardPart {
  const factory WizardPart({
    required String name,
    required int width,
    required int length,
    required int quantity,
    required MaterialTier material,
    @Default(false) bool needsEdgeBanding,
    String? notes,
  }) = _WizardPart;

  factory WizardPart.fromJson(Map<String, dynamic> json) =>
      _$WizardPartFromJson(json);
}

@freezed
class HardwareList with _$HardwareList {
  const factory HardwareList({
    @Default(0) int screws4x50,
    @Default(0) int lBrackets,
    @Default(0.0) double edgeBandingMeters,
    @Default([]) List<String> additionalItems,
  }) = _HardwareList;

  factory HardwareList.fromJson(Map<String, dynamic> json) =>
      _$HardwareListFromJson(json);
}

@freezed
class CostEstimate with _$CostEstimate {
  const factory CostEstimate({
    required double totalCost,
    required double materialCost,
    required double laborCost,
    required String currency,
  }) = _CostEstimate;

  factory CostEstimate.fromJson(Map<String, dynamic> json) =>
      _$CostEstimateFromJson(json);
}
