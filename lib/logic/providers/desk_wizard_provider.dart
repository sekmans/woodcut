import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/wizard/desk_wizard_state.dart';
import '../../domain/wizard/enums.dart';
import 'smart_desk_scenario.dart';

part 'desk_wizard_provider.g.dart';

@riverpod
class DeskWizard extends _$DeskWizard {
  @override
  DeskWizardState build() {
    return const DeskWizardState();
  }

  // Adım yönetimi
  void nextStep() {
    if (_validateCurrentStep()) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void reset() {
    state = const DeskWizardState();
  }

  // Akıllı set metodları
  void setUserType(DeskUserType type) {
    state = state.copyWith(
      userType: type,
      dimensions: state.dimensions.copyWith(
        height: type.height,
        depth: type.depth,
      ),
      wantsDrawers: type == DeskUserType.student,
    );
    _validateAndWarn();
  }

  void setLayout(DeskLayout layout) {
    state = state.copyWith(layout: layout);
     _validateAndWarn();
  }

  void setDimensions(Dimensions dims) {
    state = state.copyWith(dimensions: dims);
    _validateAndWarn();
  }
  
  void setMaterial(MaterialTier tier) {
    state = state.copyWith(material: tier);
    _validateAndWarn();
  }

  // Validasyon motoru
  void _validateAndWarn() {
    final warnings = <ValidationWarning>[];
    final dims = state.dimensions;
    final material = state.material;

    // Bel verme riski kontrolü
    if (dims.width > material.maxSpan && state.layout == DeskLayout.straight) {
      warnings.add(const ValidationWarning(
        type: WarningType.saggingRisk,
        message: 'Masa uzunluğu risk oluşturabilir',
        suggestion: 'Orta destek ayağı ekleyin veya premium malzeme seçin',
      ));
    }

    // Minimum boyut kontrolü
    if (dims.width < 80 || dims.depth < 40) {
      warnings.add(const ValidationWarning(
        type: WarningType.tooSmall,
        message: 'Çalışma alanı ergonomik minimum değerlerin altında',
      ));
    }

    state = state.copyWith(warnings: warnings);
  }

  // Recipe generation tetikleyici
  Future<void> generateRecipe() async {
    state = state.copyWith(generatedRecipe: null); // Loading state if we had one
    
    try {
      final recipe = await ref.read(smartDeskScenarioProvider.notifier).generate(state);
      state = state.copyWith(generatedRecipe: recipe);
    } catch (e) {
      // Error handling
      print('Generation error: $e');
    }
  }

  bool _validateCurrentStep() {
    switch (state.currentStep) {
      case 0: return state.userType != null;
      case 1: return state.layout != null;
      case 2: return state.dimensions.width >= 80;
      default: return true;
    }
  }
}
