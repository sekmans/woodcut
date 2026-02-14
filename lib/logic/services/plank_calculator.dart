import 'package:uuid/uuid.dart';
import '../../domain/models/lumber_material.dart';
import '../../domain/models/part.dart';
import '../../domain/enums/part_type.dart';
import '../../domain/enums/grain_direction.dart';

class PlankCalculator {
  static const _uuid = Uuid();

  /// Masa parçalarını hesaplar
  static List<Part> calculateParts({
    required double tableWidth, // Masa Genişliği (cm) -> mm'ye çevrilecek
    required double tableDepth, // Masa Derinliği (cm) -> mm'ye çevrilecek
    required double tableHeight, // Masa Yüksekliği (cm) -> mm'ye çevrilecek
    required LumberMaterial topMaterial,
    required LumberMaterial legMaterial,
  }) {
    final parts = <Part>[];
    
    // cm -> mm
    final w = tableWidth * 10;
    final d = tableDepth * 10;
    final h = tableHeight * 10;

    // --- 1. Tabla Hesabı ---
    if (topMaterial.type == LumberType.panel) {
      // Tek parça
      parts.add(Part(
        id: _uuid.v4(),
        name: 'Masa Tablası (Tek Parça)',
        type: PartType.tableTop,
        originalWidth: w,
        originalHeight: d,
        finalWidth: w,
        finalHeight: d,
        quantity: 1,
        grainDirection: GrainDirection.horizontal,
      ));
    } else {
      // Plank (Birleştirme)
      // Kaç sıra gerekli?
      // Tablanın DERİNLİĞİ boyunca tahtalar dizilir (genellikle).
      // Kullanıcı "Genişlik" dediğinde masanın uzun kenarını (sağdan sola) kasteder.
      // Derinlik (Depth) ise önden arkaya olan mesafe.
      // Tahtalar genelde uzunlamasına (genişlik boyunca) uzanır ve derinlik boyunca yan yana dizilir.
      
      final plankWidth = topMaterial.width;
      final count = (d / plankWidth).ceil();
      
      // Her parça masanın tam genişliği kadar uzunlukta olacak.
      // Genişlikleri ise plankWidth kadar.
      // Son parça kesilebilir ama burada basitçe tam sayı kadar ekleyelim veya
      // son parçayı daraltabiliriz. Basit olması için: "count" kadar tam boy parça.
      // (Gerçek hayatta son parça kesilir, ama liste için: count adet X mm genişliğinde parça)
      
      for (int i = 0; i < count; i++) {
        parts.add(Part(
          id: _uuid.v4(),
          name: 'Tabla Parçası (${i + 1}/$count)',
          type: PartType.tableTop,
          originalWidth: w, // Uzunluk (Grain yönü)
          originalHeight: plankWidth, // Genişlik
          finalWidth: w,
          finalHeight: plankWidth,
          quantity: 1,
          grainDirection: GrainDirection.horizontal,
        ));
      }
    }

    // --- 2. Ayak Hesabı ---
    // 4 adet ayak
    // Yükseklik = Masa Yüksekliği - Tabla Kalınlığı
    final legHeight = h - topMaterial.thickness;

    // Eğer bacak malzemesi kalınsa (örn: kütük 10x10), 4 tane dikme.
    // Structural tipte düz kesim varsayıyoruz.
    parts.add(Part(
      id: _uuid.v4(),
      name: 'Masa Ayağı',
      type: PartType.leg,
      originalWidth: legMaterial.width,
      originalHeight: legHeight,
      finalWidth: legMaterial.width,
      finalHeight: legHeight,
      quantity: 4, // 4 ayak
      grainDirection: GrainDirection.vertical,
    ));

    // --- 3. Perde (Skirt) Opsiyonel ---
    // Basit olması için şimdilik eklemeyelim veya
    // masa 150cm'den uzunsa ekleyelim uyarısı zaten var.
    // İstersek basit bir perde desteği ekleyebiliriz.
    // Şimdilik sadece ana parçalar.

    return parts;
  }
}
