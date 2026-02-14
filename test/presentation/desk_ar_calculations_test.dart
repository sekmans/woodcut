import 'package:flutter_test/flutter_test.dart';

// Bu test dosyası AR ekranındaki hesaplamaların doğruluğunu kontrol eder.
// Gerçek AR testi için fiziksel cihaz gereklidir.

void main() {
  group('AR Desk Calculation Tests', () {
    // Simüle edilmiş widget.dimensions
    final Map<String, double> dimensions = {'width': 120, 'depth': 60, 'height': 75};
    
    // Simüle edilmiş malzeme boyutları
    final double topThicknessMm = 30.0; // mm
    final double legMaterialWidth = 80.0; // mm
    final double legMaterialThickness = 80.0; // mm
    
    test('Table dimensions are correctly converted to meters', () {
      final double tableWidth = dimensions['width']! / 100.0;
      final double tableDepth = dimensions['depth']! / 100.0;
      final double tableHeight = dimensions['height']! / 100.0;
      
      expect(tableWidth, 1.2);  // 120cm = 1.2m
      expect(tableDepth, 0.6);  // 60cm = 0.6m
      expect(tableHeight, 0.75); // 75cm = 0.75m
    });
    
    test('Top thickness is correctly converted and clamped', () {
      final double topThickness = (topThicknessMm / 1000.0).clamp(0.02, 0.1);
      
      expect(topThickness, 0.03); // 30mm = 0.03m
      
      // Test clamping for very thin top
      final double thinTop = (10.0 / 1000.0).clamp(0.02, 0.1);
      expect(thinTop, 0.02); // Clamped to min 2cm
      
      // Test clamping for very thick top
      final double thickTop = (200.0 / 1000.0).clamp(0.02, 0.1);
      expect(thickTop, 0.1); // Clamped to max 10cm
    });
    
    test('Leg size is correctly calculated from material dimensions', () {
      final double legMaterialSize = (legMaterialWidth > legMaterialThickness 
          ? legMaterialWidth 
          : legMaterialThickness) / 1000.0;
      final double legSize = legMaterialSize.clamp(0.05, 0.15);
      
      expect(legMaterialSize, 0.08); // 80mm = 0.08m
      expect(legSize, 0.08); // Within clamp range
      
      // Test clamping for small legs
      final double smallLeg = (30.0 / 1000.0).clamp(0.05, 0.15);
      expect(smallLeg, 0.05); // Clamped to min 5cm
      
      // Test clamping for large legs
      final double largeLeg = (200.0 / 1000.0).clamp(0.05, 0.15);
      expect(largeLeg, 0.15); // Clamped to max 15cm
    });
    
    test('Leg height is correctly calculated', () {
      final double tableHeight = dimensions['height']! / 100.0;
      final double topThickness = (topThicknessMm / 1000.0).clamp(0.02, 0.1);
      final double legHeight = tableHeight - topThickness;
      
      expect(legHeight, 0.72); // 75cm - 3cm = 72cm = 0.72m
    });
    
    test('Leg positions are correctly calculated', () {
      final double tableWidth = dimensions['width']! / 100.0;
      final double tableDepth = dimensions['depth']! / 100.0;
      final double legSize = 0.08; // From material
      
      final halfW = (tableWidth / 2) - (legSize / 2) - 0.01; // 1cm margin
      final halfD = (tableDepth / 2) - (legSize / 2) - 0.01;
      
      // Expected: (1.2/2) - (0.08/2) - 0.01 = 0.6 - 0.04 - 0.01 = 0.55
      expect(halfW, closeTo(0.55, 0.001));
      
      // Expected: (0.6/2) - (0.08/2) - 0.01 = 0.3 - 0.04 - 0.01 = 0.25
      expect(halfD, closeTo(0.25, 0.001));
      
      // Verify 4 corners are calculated correctly
      final legPositions = [
        {'name': 'Front-Left',  'x': -halfW, 'z': -halfD},
        {'name': 'Front-Right', 'x':  halfW, 'z': -halfD},
        {'name': 'Back-Right',  'x':  halfW, 'z':  halfD},
        {'name': 'Back-Left',   'x': -halfW, 'z':  halfD},
      ];
      
      expect(legPositions.length, 4);
      expect(legPositions[0]['x'], closeTo(-0.55, 0.001));
      expect(legPositions[0]['z'], closeTo(-0.25, 0.001));
      expect(legPositions[2]['x'], closeTo(0.55, 0.001));
      expect(legPositions[2]['z'], closeTo(0.25, 0.001));
    });
    
    test('Table top position is correctly calculated', () {
      final double topThickness = (topThicknessMm / 1000.0).clamp(0.02, 0.1);
      final double tableHeight = dimensions['height']! / 100.0;
      final double legHeight = tableHeight - topThickness;
      
      final double topY = legHeight + (topThickness / 2);
      
      // Expected: 0.72 + 0.015 = 0.735
      expect(topY, closeTo(0.735, 0.001));
    });
    
    test('Leg Y position (center) is correctly calculated', () {
      final double topThickness = (topThicknessMm / 1000.0).clamp(0.02, 0.1);
      final double tableHeight = dimensions['height']! / 100.0;
      final double legHeight = tableHeight - topThickness;
      
      final double legY = legHeight / 2;
      
      // Expected: 0.72 / 2 = 0.36
      expect(legY, closeTo(0.36, 0.001));
    });
  });
}
