import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import '../enums/part_type.dart';

part 'placed_piece.freezed.dart';
part 'placed_piece.g.dart';

/// Yerleştirilmiş parça modeli - plaka üzerine yerleştirilmiş parça
@freezed
@HiveType(typeId: 4)
class PlacedPiece with _$PlacedPiece {
  const PlacedPiece._();

  const factory PlacedPiece({
    /// Orijinal parça kimliği
    @HiveField(0) required String partId,
    
    /// X koordinatı (mm) - sol üst köşe
    @HiveField(1) required double x,
    
    /// Y koordinatı (mm) - sol üst köşe
    @HiveField(2) required double y,
    
    /// Genişlik (mm)
    @HiveField(3) required double width,
    
    /// Yükseklik (mm)
    @HiveField(4) required double height,
    
    /// Hangi plakada olduğu (0-indexed)
    @HiveField(5) required int plateIndex,
    
    /// Parça tipi (görselleştirme için)
    @HiveField(6) required PartType partType,
    
    /// Döndürüldü mü?
    @HiveField(7) @Default(false) bool isRotated,
  }) = _PlacedPiece;

  factory PlacedPiece.fromJson(Map<String, dynamic> json) =>
      _$PlacedPieceFromJson(json);

  /// Parça alanı (mm²)
  double get areaInSquareMm => width * height;

  /// Sağ kenar koordinatı
  double get right => x + width;

  /// Alt kenar koordinatı
  double get bottom => y + height;
}
