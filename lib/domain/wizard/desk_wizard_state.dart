import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';
import 'desk_recipe.dart';

part 'desk_wizard_state.freezed.dart';
part 'desk_wizard_state.g.dart';

@freezed
class DeskWizardState with _$DeskWizardState {
  const factory DeskWizardState({
    @Default(0) int currentStep,
    DeskUserType? userType,
    DeskLayout? layout,
    @Default(Dimensions()) Dimensions dimensions,
    @Default(false) bool wantsDrawers,
    @Default(MaterialTier.standard) MaterialTier material,
    @Default([]) List<ValidationWarning> warnings,
    @Default(null) DeskRecipe? generatedRecipe,
  }) = _DeskWizardState;
  
  factory DeskWizardState.fromJson(Map<String, dynamic> json) => 
    _$DeskWizardStateFromJson(json);
}

@freezed
class Dimensions with _$Dimensions {
  const factory Dimensions({
    @Default(120) int width, // cm
    @Default(60) int depth,
    @Default(75) int height,
    @Default(null) int? secondaryWidth, // L-shape için
  }) = _Dimensions;

  factory Dimensions.fromJson(Map<String, dynamic> json) =>
      _$DimensionsFromJson(json);

  factory Dimensions.empty() => const Dimensions();
}

@freezed
class ValidationWarning with _$ValidationWarning {
  const factory ValidationWarning({
    required WarningType type,
    required String message,
    String? suggestion,
  }) = _ValidationWarning;

  factory ValidationWarning.fromJson(Map<String, dynamic> json) =>
      _$ValidationWarningFromJson(json);
}

enum WarningType { saggingRisk, tooSmall, materialMismatch, structuralIssue }
