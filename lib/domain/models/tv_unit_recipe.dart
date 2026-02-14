import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/tv_unit_style.dart';
import 'lumber_material.dart';

part 'tv_unit_recipe.freezed.dart';

@freezed
class TvUnitRecipe with _$TvUnitRecipe {
  const factory TvUnitRecipe({
    required String id,
    required double width,    // cm
    required double height,   // cm
    required double depth,    // cm
    required TvUnitStyle style,
    required double plateWidth,  // cm
    required double plateHeight, // cm
    @Default(true) bool hasDrawers,
    @Default(false) bool hasDoors,
    @Default(2) int doorCount,
    @Default(18.0) double thickness, // mm
  }) = _TvUnitRecipe;
}
