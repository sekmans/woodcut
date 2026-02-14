import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:woodcut/domain/wizard/enums.dart';
import 'package:woodcut/domain/wizard/desk_wizard_state.dart';
import 'package:woodcut/logic/providers/desk_wizard_provider.dart';

void main() {
  group('DeskWizard Provider Tests', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state is correct', () {
      final state = container.read(deskWizardProvider);
      expect(state.currentStep, 0);
      expect(state.userType, null);
      expect(state.layout, null);
    });

    test('setUserType updates dimensions correctly', () {
      final notifier = container.read(deskWizardProvider.notifier);
      
      notifier.setUserType(DeskUserType.child);
      
      final state = container.read(deskWizardProvider);
      expect(state.dimensions.height, 65);
      expect(state.userType, DeskUserType.child);
    });

    test('validation warns on sagging risk', () {
      final notifier = container.read(deskWizardProvider.notifier);
      
      // Önce gerekli adımları ayarla (Layout düz masa olmalı)
      notifier.setLayout(DeskLayout.straight);
      
      // Geniş bir masa ve zayıf malzeme
      notifier.setDimensions(const Dimensions(width: 180, depth: 60));
      notifier.setMaterial(MaterialTier.economy);
      
      final warnings = container.read(deskWizardProvider).warnings;
      expect(warnings.any((w) => w.type == WarningType.saggingRisk), true);
    });

    test('nextStep validation logic', () {
      final notifier = container.read(deskWizardProvider.notifier);
      
      // İlk adımda seçim yapılmadan ileri gitmeye çalış
      notifier.nextStep();
      expect(container.read(deskWizardProvider).currentStep, 0);

      // Seçim yapıp ileri git
      notifier.setUserType(DeskUserType.gamer);
      notifier.nextStep();
      expect(container.read(deskWizardProvider).currentStep, 1);
    });
  });
}
