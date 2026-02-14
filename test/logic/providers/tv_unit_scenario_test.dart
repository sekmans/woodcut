import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:woodcut/domain/models/tv_unit_recipe.dart';
import 'package:woodcut/domain/enums/tv_unit_style.dart';
import 'package:woodcut/logic/providers/tv_unit_scenario.dart';
import 'package:woodcut/domain/enums/part_type.dart';

void main() {
  group('TvUnitScenario Tests', () {
    late ProviderContainer container;
    
    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('generateParts should create correct panels for modern console style', () {
      final recipe = TvUnitRecipe(
        id: '1',
        width: 160,
        height: 45,
        depth: 40,
        style: TvUnitStyle.modernConsole,
        plateWidth: 121,
        plateHeight: 280,
        hasDoors: true,
        doorCount: 3,
        thickness: 18.0,
      );

      final scenario = container.read(tvUnitScenarioProvider.notifier);
      final parts = scenario.generateParts(recipe);

      // Verify basic panels
      expect(parts.any((p) => p.name == 'Gövde Üst Tabla'), isTrue);
      expect(parts.any((p) => p.name == 'Gövde Alt Tabla'), isTrue);
      expect(parts.where((p) => p.type == PartType.sidePanel).length, greaterThanOrEqualTo(2));
      
      // Verify legs for modernConsole
      expect(parts.any((p) => p.type == PartType.leg), isTrue);
      expect(parts.firstWhere((p) => p.type == PartType.leg).quantity, 4);
    });

    test('generateParts should not create legs for floating style', () {
      final recipe = TvUnitRecipe(
        id: '2',
        width: 120,
        height: 30,
        depth: 35,
        style: TvUnitStyle.floating,
        plateWidth: 121,
        plateHeight: 280,
        hasDoors: false,
        hasDrawers: true,
        thickness: 18.0,
      );

      final scenario = container.read(tvUnitScenarioProvider.notifier);
      final parts = scenario.generateParts(recipe);

      // Verify no legs
      expect(parts.any((p) => p.type == PartType.leg), isFalse);
    });

    test('generateParts should create correct number of doors', () {
      final recipe = TvUnitRecipe(
        id: '3',
        width: 200,
        height: 40,
        depth: 40,
        style: TvUnitStyle.modernConsole,
        plateWidth: 121,
        plateHeight: 280,
        hasDoors: true,
        doorCount: 4,
        thickness: 18.0,
      );

      final scenario = container.read(tvUnitScenarioProvider.notifier);
      final parts = scenario.generateParts(recipe);

      final doorPart = parts.firstWhere((p) => p.type == PartType.door);
      expect(doorPart.quantity, 4);
    });
  });
}
