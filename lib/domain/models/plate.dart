import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import '../enums/grain_direction.dart';
import '../../core/constants/app_constants.dart';

part 'plate.freezed.dart';
part 'plate.g.dart';

/// Plaka modeli - standart ahşap plaka özellikleri
@freezed
@HiveType(typeId: 3)
class Plate with _$Plate {
  const Plate._();

  const factory Plate({
    /// Plaka genişliği (mm)
    @HiveField(0) required double width,
    
    /// Plaka yüksekliği (mm)
    @HiveField(1) required double height,
    
    /// Grain (doku) yönü
    @HiveField(2) required GrainDirection grainDirection,
    
    /// Plaka birim fiyatı (TL)
    @HiveField(3) required double pricePerPlate,
  }) = _Plate;

  factory Plate.fromJson(Map<String, dynamic> json) => _$PlateFromJson(json);

  /// Varsayılan standart plaka (2800x2070mm)
  factory Plate.standard() => const Plate(
        width: AppConstants.defaultPlateWidth,
        height: AppConstants.defaultPlateHeight,
        grainDirection: GrainDirection.horizontal,
        pricePerPlate: AppConstants.defaultPlatePrice,
      );

  /// Plaka alanı (m²)
  double get areaInSquareMeters =>
      (width * height) / AppConstants.mmSquaredToMSquared;

  /// Plaka alanı (mm²)
  double get areaInSquareMm => width * height;
}
