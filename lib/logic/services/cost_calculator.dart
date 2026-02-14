import '../../domain/models/cutting_plan.dart';
import '../../domain/models/plate.dart';
import '../../core/constants/app_constants.dart';

/// Maliyet hesaplayıcı
class CostCalculator {
  /// Kesim planına maliyet bilgisi ekle
  CuttingPlan calculateCost(CuttingPlan plan, double pricePerPlate) {
    final totalCost = plan.totalPlatesUsed * pricePerPlate;
    
    return plan.copyWith(
      totalCost: totalCost,
    );
  }

  /// Plaka başına m² fiyatı hesapla
  double calculateCostPerSquareMeter(Plate plate) {
    return plate.pricePerPlate / plate.areaInSquareMeters;
  }

  /// Fire maliyeti hesapla
  double calculateWasteCost(CuttingPlan plan, Plate plate) {
    final costPerMm2 = plate.pricePerPlate / plate.areaInSquareMm;
    return plan.totalWasteArea * AppConstants.mmSquaredToMSquared * costPerMm2;
  }

  /// Maliyet özeti oluştur
  CostSummary createSummary(CuttingPlan plan, Plate plate) {
    return CostSummary(
      totalCost: plan.totalCost,
      platesUsed: plan.totalPlatesUsed,
      costPerPlate: plate.pricePerPlate,
      costPerM2: calculateCostPerSquareMeter(plate),
      wasteCost: calculateWasteCost(plan, plate),
      efficiency: plan.efficiency,
      wastePercentage: plan.wastePercentage,
    );
  }
}

/// Maliyet özeti modeli
class CostSummary {
  final double totalCost;
  final int platesUsed;
  final double costPerPlate;
  final double costPerM2;
  final double wasteCost;
  final double efficiency;
  final double wastePercentage;

  const CostSummary({
    required this.totalCost,
    required this.platesUsed,
    required this.costPerPlate,
    required this.costPerM2,
    required this.wasteCost,
    required this.efficiency,
    required this.wastePercentage,
  });

  String get formattedTotalCost => '${totalCost.toStringAsFixed(0)} TL';
  String get formattedCostPerM2 => '${costPerM2.toStringAsFixed(0)} TL/m²';
  String get formattedWasteCost => '${wasteCost.toStringAsFixed(0)} TL';
  String get formattedEfficiency => '%${efficiency.toStringAsFixed(1)}';
  String get formattedWastePercentage => '%${wastePercentage.toStringAsFixed(1)}';
}
