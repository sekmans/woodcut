import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import '../enums/grain_direction.dart';

part 'material.freezed.dart';
part 'material.g.dart';

/// Malzeme modeli - ahşap plaka malzeme özellikleri
@freezed
@HiveType(typeId: 2)
class Material with _$Material {
  const factory Material({
    /// Malzeme kalınlığı (mm)
    @HiveField(0) required double thickness,
    
    /// Grain (doku) yönü
    @HiveField(1) required GrainDirection grainDirection,
    
    /// Malzeme adı (örn: "18mm MDF")
    @HiveField(2) required String name,
  }) = _Material;

  factory Material.fromJson(Map<String, dynamic> json) =>
      _$MaterialFromJson(json);

  /// Varsayılan 18mm malzeme
  factory Material.standard() => const Material(
        thickness: 18.0,
        grainDirection: GrainDirection.horizontal,
        name: '18mm MDF',
      );
}
