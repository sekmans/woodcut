import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/cutting_plan.dart';
import '../../domain/models/part.dart';
import '../services/part_calculator.dart';
import '../services/bin_packer.dart';
import '../services/cost_calculator.dart';
import '../../core/utils/validators.dart';
import 'project_provider.dart';

/// Hesaplama durumu
sealed class CalculationState {
  const CalculationState();
}

class CalculationInitial extends CalculationState {
  const CalculationInitial();
}

class CalculationLoading extends CalculationState {
  const CalculationLoading();
}

class CalculationSuccess extends CalculationState {
  final List<Part> parts;
  final CuttingPlan cuttingPlan;

  const CalculationSuccess({
    required this.parts,
    required this.cuttingPlan,
  });
}

class CalculationError extends CalculationState {
  final String message;
  final String? suggestion;

  const CalculationError({
    required this.message,
    this.suggestion,
  });
}

/// Hesaplama notifier
class CalculationNotifier extends StateNotifier<CalculationState> {
  final Ref ref;
  final PartCalculator _partCalculator;
  final BinPacker _binPacker;
  final CostCalculator _costCalculator;

  CalculationNotifier(this.ref)
      : _partCalculator = PartCalculator(),
        _binPacker = BinPacker(),
        _costCalculator = CostCalculator(),
        super(const CalculationInitial());

  /// Hesaplama yap
  Future<void> calculate({
    bool topEdge = false,
    bool bottomEdge = false,
    bool leftEdge = false,
    bool rightEdge = false,
  }) async {
    state = const CalculationLoading();

    try {
      final project = ref.read(projectProvider);

      // Validasyon
      final validator = ProjectValidator(
        plate: project.plate,
        thickness: project.thickness,
        sawKerf: project.sawKerf,
      );

      final validationResult = validator.validateAll(
        width: project.externalWidth,
        height: project.externalHeight,
        depth: project.externalDepth,
        shelfCount: project.shelfCount,
      );

      if (!validationResult.isValid) {
        state = CalculationError(
          message: validationResult.errorMessage!,
          suggestion: validationResult.suggestion,
        );
        return;
      }

      // Simulate async operation for UI responsiveness
      await Future.delayed(const Duration(milliseconds: 100));

      // Parça hesapla
      final parts = _partCalculator.calculateParts(
        project,
        topEdge: topEdge,
        bottomEdge: bottomEdge,
        leftEdge: leftEdge,
        rightEdge: rightEdge,
      );

      await _performCalculation(parts);
    } catch (e) {
      state = CalculationError(
        message: 'Hesaplama hatası: ${e.toString()}',
      );
    }
  }

  /// Özel parça listesi ile hesaplama yap (Senaryolar için)
  Future<void> calculateWithParts(List<Part> parts) async {
    state = const CalculationLoading();
    try {
      await Future.delayed(const Duration(milliseconds: 100));
      await _performCalculation(parts);
    } catch (e) {
      state = CalculationError(
        message: 'Hesaplama hatası: ${e.toString()}',
      );
    }
  }

  /// Ortak hesaplama mantığı
  Future<void> _performCalculation(List<Part> parts) async {
    final project = ref.read(projectProvider);
    
    // Bin packing
    var cuttingPlan = _binPacker.optimize(
      parts: parts,
      plate: project.plate,
      sawKerf: project.sawKerf,
    );

    // Maliyet hesapla
    cuttingPlan = _costCalculator.calculateCost(
      cuttingPlan,
      project.plate.pricePerPlate,
    );

    // Sonuçları kaydet
    ref.read(projectProvider.notifier).setCalculationResults(
          parts: parts,
          cuttingPlan: cuttingPlan,
        );

    state = CalculationSuccess(
      parts: parts,
      cuttingPlan: cuttingPlan,
    );
  }

  /// Durumu sıfırla
  void reset() {
    state = const CalculationInitial();
  }
}

/// Hesaplama provider
final calculationProvider =
    StateNotifierProvider<CalculationNotifier, CalculationState>(
  (ref) => CalculationNotifier(ref),
);
