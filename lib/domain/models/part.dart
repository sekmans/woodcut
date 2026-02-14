import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import '../enums/part_type.dart';
import '../enums/grain_direction.dart';

part 'part.freezed.dart';
part 'part.g.dart';

/// Parça modeli - kesimi yapılacak mobilya parçası
@freezed
@HiveType(typeId: 1)
class Part with _$Part {
  const Part._();

  @HiveField(0)
  const factory Part({
    /// Benzersiz parça kimliği
    @HiveField(1) required String id,
    
    /// Parça adı (Örn: "Tabla Parçası")
    @HiveField(14) String? name,
    
    /// Parça tipi (YAN, ÜST, ALT, RAF)
    @HiveField(2) required PartType type,
    
    /// Orijinal genişlik (mm) - hesaplama sonrası
    @HiveField(3) required double originalWidth,
    
    /// Orijinal yükseklik (mm) - hesaplama sonrası
    @HiveField(4) required double originalHeight,
    
    /// Final genişlik (mm) - grain normalleştirme sonrası
    @HiveField(5) required double finalWidth,
    
    /// Final yükseklik (mm) - grain normalleştirme sonrası
    @HiveField(6) required double finalHeight,
    
    /// Adet sayısı
    @HiveField(7) required int quantity,
    
    /// Grain yönü
    @HiveField(8) required GrainDirection grainDirection,
    
    /// Grain normalleştirme için döndürülmüş mü?
    @HiveField(9) @Default(false) bool isRotated,
    
    // ====== EDGE BANDING (Kenar Bandı) ======
    /// Üst kenar bandı
    @HiveField(10) @Default(false) bool topEdge,
    
    /// Alt kenar bandı
    @HiveField(11) @Default(false) bool bottomEdge,
    
    /// Sol kenar bandı
    @HiveField(12) @Default(false) bool leftEdge,
    
    /// Sağ kenar bandı
    @HiveField(13) @Default(false) bool rightEdge,
  }) = _Part;

  factory Part.fromJson(Map<String, dynamic> json) => _$PartFromJson(json);

  /// Parça alanı (mm²) - tek parça
  double get areaInSquareMm => finalWidth * finalHeight;

  /// Toplam alan (mm²) - adet dahil
  double get totalAreaInSquareMm => areaInSquareMm * quantity;

  /// Görüntüleme için ölçü metni
  String get dimensionText => '${finalWidth.toInt()}×${finalHeight.toInt()} mm';

  /// Bantlı kenar sayısı
  int get edgeBandCount {
    int count = 0;
    if (topEdge) count++;
    if (bottomEdge) count++;
    if (leftEdge) count++;
    if (rightEdge) count++;
    return count;
  }

  /// Bantlı kenarların kısa gösterimi (örn: "Ü-A-S-Sğ")
  String get edgeBandText {
    List<String> edges = [];
    if (topEdge) edges.add('Ü');
    if (bottomEdge) edges.add('A');
    if (leftEdge) edges.add('S');
    if (rightEdge) edges.add('Sğ');
    return edges.isEmpty ? '-' : edges.join('-');
  }
}
