import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';
import 'material.dart';
import 'plate.dart';
import 'part.dart';
import 'cutting_plan.dart';
import '../../core/constants/app_constants.dart';

part 'project.freezed.dart';
part 'project.g.dart';

/// Proje modeli - kullanıcının tüm girdi ve çıktıları
@freezed
@HiveType(typeId: 0)
class Project with _$Project {
  const Project._();

  const factory Project({
    /// Benzersiz proje kimliği
    @HiveField(0) required String id,
    
    /// Proje adı
    @HiveField(1) @Default('Yeni Raf') String name,
    
    /// Dış genişlik (mm)
    @HiveField(2) required double externalWidth,
    
    /// Dış yükseklik (mm)
    @HiveField(3) required double externalHeight,
    
    /// Dış derinlik (mm)
    @HiveField(4) required double externalDepth,
    
    /// Ara raf adedi (üst/alt hariç)
    @HiveField(5) required int shelfCount,
    
    /// Malzeme bilgisi
    @HiveField(6) required Material material,
    
    /// Plaka bilgisi
    @HiveField(7) required Plate plate,
    
    /// Testere kesim payı (mm)
    @HiveField(8) required double sawKerf,
    
    /// Hesaplanan parçalar
    @HiveField(9) @Default([]) List<Part> parts,
    
    /// Kesim planı (hesaplandıysa)
    @HiveField(10) CuttingPlan? cuttingPlan,
    
    /// Oluşturulma tarihi
    @HiveField(11) DateTime? createdAt,
  }) = _Project;

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);

  /// Varsayılan boş proje
  factory Project.initial() => Project(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        externalWidth: 600,
        externalHeight: 1000,
        externalDepth: 300,
        shelfCount: 2,
        material: Material.standard(),
        plate: Plate.standard(),
        sawKerf: AppConstants.defaultSawKerf,
        createdAt: DateTime.now(),
      );

  /// Malzeme kalınlığı kısayolu
  double get thickness => material.thickness;

  /// İç genişlik (yan paneller düşüldükten sonra)
  double get internalWidth => externalWidth - (2 * thickness);

  /// Toplam parça sayısı
  int get totalPartCount {
    if (parts.isEmpty) return 0;
    return parts.fold(0, (sum, part) => sum + part.quantity);
  }
}
