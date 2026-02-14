import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'placed_piece.dart';
import 'rectangle.dart';

part 'plate_layout.freezed.dart';
part 'plate_layout.g.dart';

/// Plaka yerleşim modeli - tek plaka üzerindeki kesim planı
@freezed
@HiveType(typeId: 6)
class PlateLayout with _$PlateLayout {
  const PlateLayout._();

  const factory PlateLayout({
    /// Plaka indeksi (0-indexed)
    @HiveField(0) required int plateId,
    
    /// Yerleştirilmiş parçalar
    @HiveField(1) @Default([]) List<PlacedPiece> placedPieces,
    
    /// Boş dikdörtgenler (bin packing için)
    @HiveField(2) @Default([]) List<Rectangle> freeRectangles,
    
    /// Kullanılan alan (mm²)
    @HiveField(3) @Default(0.0) double usedArea,
    
    /// Fire alanı (mm²)
    @HiveField(4) @Default(0.0) double wasteArea,

    /// Yeniden kullanılabilir parçalar (Firez)
    @HiveField(5) @Default([]) List<Rectangle> firezRectangles,
  }) = _PlateLayout;

  factory PlateLayout.fromJson(Map<String, dynamic> json) =>
      _$PlateLayoutFromJson(json);

  /// Parça sayısı
  int get pieceCount => placedPieces.length;
}
