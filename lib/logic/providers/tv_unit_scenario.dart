import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/models/part.dart';
import '../../domain/models/tv_unit_recipe.dart';
import '../../domain/enums/tv_unit_style.dart';
import '../../domain/enums/part_type.dart';
import '../../domain/enums/grain_direction.dart';
import 'package:uuid/uuid.dart';

part 'tv_unit_scenario.g.dart';

@riverpod
class TvUnitScenario extends _$TvUnitScenario {
  static const _uuid = Uuid();

  @override
  void build() {}

  List<Part> generateParts(TvUnitRecipe recipe) {
    final parts = <Part>[];
    
    // cm -> mm
    final w = recipe.width * 10;
    final h = recipe.height * 10;
    final d = recipe.depth * 10;
    final t = recipe.thickness;

    // 1. Gövde (Body)
    // Alt ve Üst Tablalar
    parts.add(Part(
      id: _uuid.v4(),
      name: 'Gövde Üst Tabla',
      type: PartType.shelf, // TV Unit is shelf-like structure
      originalWidth: w,
      originalHeight: d,
      finalWidth: w,
      finalHeight: d,
      quantity: 1,
      grainDirection: GrainDirection.horizontal,
    ));

    parts.add(Part(
      id: _uuid.v4(),
      name: 'Gövde Alt Tabla',
      type: PartType.shelf,
      originalWidth: w,
      originalHeight: d,
      finalWidth: w,
      finalHeight: d,
      quantity: 1,
      grainDirection: GrainDirection.horizontal,
    ));

    // Yan Dikmeler (Side Panels)
    // Yükseklik = Toplam Yükseklik - (Alt + Üst Kalınlık)
    final insideH = h - (2 * t);
    parts.add(Part(
      id: _uuid.v4(),
      name: 'Gövde Yan Dikme',
      type: PartType.sidePanel,
      originalWidth: d,
      originalHeight: insideH,
      finalWidth: d,
      finalHeight: insideH,
      quantity: 2,
      grainDirection: GrainDirection.vertical,
    ));

    // 2. Arkalık (Back Panel)
    // Basitçe iç ölçüye göre (Kanal payı vs eklenmedi şimdilik)
    parts.add(Part(
      id: _uuid.v4(),
      name: 'Arkalık (HDF)',
      type: PartType.backPanel,
      originalWidth: w - 8, // 4mm kanal payı
      originalHeight: insideH + 8,
      finalWidth: w - 8,
      finalHeight: insideH + 8,
      quantity: 1,
      grainDirection: GrainDirection.vertical,
    ));

    // 3. Bölmeler ve İç Raflar
    // Kapak sayısına göre dikey bölmeler
    int sectionCount = recipe.doorCount > 0 ? recipe.doorCount : 1;
    if (recipe.hasDrawers && sectionCount == 1) sectionCount = 2; // Default if multi-purpose
    
    final dividerCount = sectionCount - 1;
    if (dividerCount > 0) {
      parts.add(Part(
        id: _uuid.v4(),
        name: 'İç Bölme Dikmesi',
        type: PartType.sidePanel,
        originalWidth: d - 20, // Arkalık payı
        originalHeight: insideH,
        finalWidth: d - 20,
        finalHeight: insideH,
        quantity: dividerCount,
        grainDirection: GrainDirection.vertical,
      ));
    }

    // Hareketli Raflar (Kapaklı bölmeler için)
    if (recipe.hasDoors) {
      final sectionWidth = (w - (2 * t) - (dividerCount * t)) / sectionCount;
      parts.add(Part(
        id: _uuid.v4(),
        name: 'Hareketli Raf',
        type: PartType.shelf,
        originalWidth: sectionWidth - 2, // Montaj payı
        originalHeight: d - 30, // Derinlik payı
        finalWidth: sectionWidth - 2,
        finalHeight: d - 30,
        quantity: recipe.doorCount,
        grainDirection: GrainDirection.horizontal,
      ));
    }

    // 4. Kapaklar ve Çekmeceler
    if (recipe.hasDoors) {
      final doorW = (w - 4) / recipe.doorCount; // Boşluk payı
      final doorH = h - 4;
      parts.add(Part(
        id: _uuid.v4(),
        name: 'Kapak',
        type: PartType.door,
        originalWidth: doorW,
        originalHeight: doorH,
        finalWidth: doorW,
        finalHeight: doorH,
        quantity: recipe.doorCount,
        grainDirection: GrainDirection.vertical,
      ));
    }

    // 5. Ayaklar (Stile göre)
    if (recipe.style.hasLegs) {
      parts.add(Part(
        id: _uuid.v4(),
        name: recipe.style == TvUnitStyle.retro ? 'Retro Lükens Ayak' : 'Kare Ayak',
        type: PartType.leg,
        originalWidth: 50,
        originalHeight: 150, // 15cm standart
        finalWidth: 50,
        finalHeight: 150,
        quantity: 4,
        grainDirection: GrainDirection.vertical,
      ));
    }

    return parts;
  }
}
