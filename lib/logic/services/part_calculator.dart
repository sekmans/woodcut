import '../../domain/models/part.dart';
import '../../domain/models/project.dart';
import '../../domain/enums/part_type.dart';
import '../../domain/enums/grain_direction.dart';

/// Parça hesaplayıcı - mobilya ölçülerinden parça listesi türetir
class PartCalculator {
  /// Proje ölçülerinden parça listesi hesapla
  List<Part> calculateParts(
    Project project, {
    bool topEdge = false,
    bool bottomEdge = false,
    bool leftEdge = false,
    bool rightEdge = false,
  }) {
    final parts = <Part>[];
    
    final w = project.externalWidth;
    final h = project.externalHeight;
    final d = project.externalDepth;
    final t = project.thickness;
    final shelfCount = project.shelfCount;
    
    // İç genişlik (yan paneller düşüldükten sonra)
    final innerWidth = w - (2 * t);
    
    // 1. Sol Yan Panel: D × H
    parts.add(_createPart(
      id: 'side_left',
      type: PartType.sideLeft,
      width: d,
      height: h,
      // Yanlar için varsayılan: Ön (Left/Right karışabilir, basitleştiriyoruz: kullanıcının seçimi)
      topEdge: topEdge,
      bottomEdge: bottomEdge,
      leftEdge: leftEdge,
      rightEdge: rightEdge,
    ));
    
    // 2. Sağ Yan Panel: D × H
    parts.add(_createPart(
      id: 'side_right',
      type: PartType.sideRight,
      width: d,
      height: h,
      topEdge: topEdge,
      bottomEdge: bottomEdge,
      leftEdge: leftEdge,
      rightEdge: rightEdge,
    ));
    
    // 3. Üst Panel: (W - 2T) × D
    parts.add(_createPart(
      id: 'top',
      type: PartType.top,
      width: innerWidth,
      height: d,
      topEdge: topEdge,
      bottomEdge: bottomEdge,
      leftEdge: leftEdge,
      rightEdge: rightEdge,
    ));
    
    // 4. Alt Panel: (W - 2T) × D
    parts.add(_createPart(
      id: 'bottom',
      type: PartType.bottom,
      width: innerWidth,
      height: d,
      topEdge: topEdge,
      bottomEdge: bottomEdge,
      leftEdge: leftEdge,
      rightEdge: rightEdge,
    ));
    
    // 5. Ara Raflar: (W - 2T) × D × adet
    for (int i = 0; i < shelfCount; i++) {
      parts.add(_createPart(
        id: 'shelf_${i + 1}',
        type: PartType.shelf,
        width: innerWidth,
        height: d,
        topEdge: topEdge,
        bottomEdge: bottomEdge,
        leftEdge: leftEdge,
        rightEdge: rightEdge,
      ));
    }
    
    return parts;
  }

  /// Grain normalleştirmesiyle parça oluştur
  /// Kural: Uzun kenar her zaman width olmalı (horizontal grain)
  Part _createPart({
    required String id,
    required PartType type,
    required double width,
    required double height,
    bool topEdge = false,
    bool bottomEdge = false,
    bool leftEdge = false,
    bool rightEdge = false,
  }) {
    // Grain normalleştirme: uzun kenar → width
    final longEdge = width > height ? width : height;
    final shortEdge = width > height ? height : width;
    final isRotated = width != longEdge;

    // Normalleştirme sonrası kenar bantlarını da taşı (Basit yaklaşım: olduğu gibi bırakıyoruz, rotasyon sonrası görsel açıdan düzeltilebilir ama şimdilik teknik olarak veri saklansın)
    // NOT: Kullanıcı "Uzun Kenar" veya "Kısa Kenar" olarak düşünürse burası değişmeli.
    // Şimdilik üst/alt/sağ/sol olarak alıyoruz.

    return Part(
      id: id,
      type: type,
      originalWidth: width,
      originalHeight: height,
      finalWidth: longEdge,
      finalHeight: shortEdge,
      quantity: 1,
      grainDirection: GrainDirection.horizontal,
      isRotated: isRotated,
      topEdge: topEdge,
      bottomEdge: bottomEdge,
      leftEdge: leftEdge,
      rightEdge: rightEdge,
    );
  }

  /// Parça listesini tek tek parçalara ayır (quantity > 1 olanlar için)
  List<Part> expandParts(List<Part> parts) {
    final expanded = <Part>[];
    
    for (final part in parts) {
      for (int i = 0; i < part.quantity; i++) {
        expanded.add(part.copyWith(
          id: '${part.id}_${i + 1}',
          quantity: 1,
        ));
      }
    }
    
    return expanded;
  }

  /// Parçaları yüksekliğe göre azalan sırala (BFDH için)
  List<Part> sortByHeightDescending(List<Part> parts) {
    final sorted = List<Part>.from(parts);
    sorted.sort((a, b) => b.finalHeight.compareTo(a.finalHeight));
    return sorted;
  }
}
