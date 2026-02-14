import 'package:flutter_test/flutter_test.dart';
import 'package:woodcut/domain/scenarios/corner_shelves_scenario.dart';
import 'package:woodcut/domain/enums/part_type.dart';

void main() {
  group('CornerShelvesScenario', () {
    test('Calculates correct quantities and dimensions', () {
      final scenario = CornerShelvesScenario(
        height: 200,
        widthA: 100,
        depthA: 35,
        widthB: 120,
        depthB: 20,
        thickness: 18,
        shelfCount: 7,
      );

      final parts = scenario.generateParts();

      // Module A: Side Left
      final sideLeft = parts.firstWhere((p) => p.type == PartType.sideLeft);
      expect(sideLeft.quantity, 1, reason: 'Module A should have 1 side panel');
      expect(sideLeft.finalWidth, 350.0); // 35cm * 10
      expect(sideLeft.finalHeight, 2000.0); // 200cm * 10

      // Module A: Shelves
      final shelfA = parts.firstWhere((p) => p.type == PartType.shelf && p.finalHeight == 350.0);
      expect(shelfA.quantity, 7);
      // Width = (100 * 10) - 18 = 982
      expect(shelfA.finalWidth, 982.0);

      // Module B: Side Right
      final sideRight = parts.firstWhere((p) => p.type == PartType.sideRight);
      expect(sideRight.quantity, 1, reason: 'Module B should have 1 side panel');
      expect(sideRight.finalWidth, 200.0); // 20cm * 10
      expect(sideRight.finalHeight, 2000.0); // 200cm * 10

      // Module B: Shelves
      // Effective width B = 120 - 35 = 85cm
      // Width = (85 * 10) - 18 = 832
      final shelfB = parts.firstWhere((p) => p.type == PartType.shelf && p.finalHeight == 200.0);
      expect(shelfB.quantity, 7);
      expect(shelfB.finalWidth, 832.0);
    });
  });
}
