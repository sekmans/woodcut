import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lumber_material.freezed.dart';

enum LumberType {
  structural, // Ayak/İskelet
  plank,      // Tabla Birleştirme
  panel       // Tek Parça
}

extension LumberTypeLabel on LumberType {
  String get label {
    switch (this) {
      case LumberType.structural: return 'İskelet & Ayak';
      case LumberType.plank: return 'Lata / Kalas';
      case LumberType.panel: return 'Masif Panel';
    }
  }
}

@freezed
class LumberMaterial with _$LumberMaterial {
  const factory LumberMaterial({
    required String id,
    required String name,
    required double thickness, // mm
    required double width,     // mm
    required double length,    // mm (stok boyu genelde 3000mm vs olur ama burada profilin genişliği önemli)
    required LumberType type,
    required String description,
  }) = _LumberMaterial;
}

final lumberMaterialsProvider = Provider<List<LumberMaterial>>((ref) {
  return [
    const LumberMaterial(
      id: 'lmb_1',
      name: 'Silinmiş 5x10 Kalas',
      thickness: 42,
      width: 92,
      length: 3000,
      type: LumberType.structural,
      description: 'Ayaklar için ideal, sağlam yapı',
    ),
    const LumberMaterial(
      id: 'lmb_2',
      name: 'Silinmiş 10x10 Dikme',
      thickness: 90,
      width: 90,
      length: 3000,
      type: LumberType.structural,
      description: 'Kütük ayak ve ağır yükler için',
    ),
    const LumberMaterial(
      id: 'lmb_3',
      name: 'Tablalık Çam (Dar)',
      thickness: 18,
      width: 90,
      length: 3000,
      type: LumberType.plank,
      description: 'Ekonomik birleştirme için',
    ),
    const LumberMaterial(
      id: 'lmb_4',
      name: 'Tablalık Çam (Geniş)',
      thickness: 28,
      width: 190,
      length: 3000,
      type: LumberType.plank,
      description: 'Tok ve geniş görünüm',
    ),
    const LumberMaterial(
      id: 'lmb_5',
      name: 'Masif Panel (Çam)',
      thickness: 30,
      width: 1220,
      length: 2800,
      type: LumberType.panel,
      description: 'Tek parça, eksiz kalite',
    ),
  ];
});
