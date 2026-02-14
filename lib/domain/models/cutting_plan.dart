import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'plate_layout.dart';
import 'part.dart';

part 'cutting_plan.freezed.dart';
part 'cutting_plan.g.dart';

/// Kesim planı modeli - tüm plakaların kesim sonucu
@freezed
@HiveType(typeId: 7)
class CuttingPlan with _$CuttingPlan {
  const CuttingPlan._();

  const factory CuttingPlan({
    /// Plaka yerleşimleri
    @HiveField(0) required List<PlateLayout> plates,
    
    /// Toplam kullanılan plaka sayısı
    @HiveField(1) required int totalPlatesUsed,
    
    /// Toplam parça alanı (m²)
    @HiveField(2) required double totalPartsArea,
    
    /// Toplam plaka alanı (m²)
    @HiveField(3) required double totalPlateArea,
    
    /// Toplam fire alanı (m²)
    @HiveField(4) required double totalWasteArea,
    
    /// Fire oranı (%)
    @HiveField(5) required double wastePercentage,
    
    /// Verimlilik (%)
    @HiveField(6) required double efficiency,
    
    /// Toplam maliyet (TL)
    @HiveField(7) required double totalCost,

    /// Sığmayan parçalar
    @HiveField(8) @Default([]) List<Part> unplacedParts,
  }) = _CuttingPlan;

  factory CuttingPlan.fromJson(Map<String, dynamic> json) =>
      _$CuttingPlanFromJson(json);

  /// Boş kesim planı
  factory CuttingPlan.empty() => const CuttingPlan(
        plates: [],
        totalPlatesUsed: 0,
        totalPartsArea: 0,
        totalPlateArea: 0,
        totalWasteArea: 0,
        wastePercentage: 0,
        efficiency: 0,
        totalCost: 0,
        unplacedParts: [],
      );

  /// Formatlanmış maliyet
  String get formattedCost => '${totalCost.toStringAsFixed(0)} TL';

  /// Formatlanmış verimlilik
  String get formattedEfficiency => '%${efficiency.toStringAsFixed(1)}';

  /// Formatlanmış fire oranı
  String get formattedWaste => '%${wastePercentage.toStringAsFixed(1)}';
}
