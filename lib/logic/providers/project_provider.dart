import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/models/project.dart';
import '../../domain/models/material.dart';
import '../../domain/models/part.dart';
import '../../domain/models/cutting_plan.dart';
import '../../domain/enums/grain_direction.dart';

/// Hive Box adı
const String projectsBoxName = 'projects';

/// Proje state notifier - kullanıcı girdilerini yönetir
class ProjectNotifier extends StateNotifier<Project> {
  final Box<Project>? _box;
  
  ProjectNotifier({Box<Project>? box}) 
      : _box = box,
        super(Project.initial());

  /// Boyutları güncelle
  void updateDimensions({
    double? width,
    double? height,
    double? depth,
  }) {
    state = state.copyWith(
      externalWidth: width ?? state.externalWidth,
      externalHeight: height ?? state.externalHeight,
      externalDepth: depth ?? state.externalDepth,
    );
  }

  /// Raf adedini güncelle
  void updateShelfCount(int count) {
    state = state.copyWith(shelfCount: count);
  }

  /// Malzeme kalınlığını güncelle
  void updateMaterialThickness(double thickness) {
    state = state.copyWith(
      material: Material(
        thickness: thickness,
        grainDirection: GrainDirection.horizontal,
        name: '${thickness.toInt()}mm MDF',
      ),
    );
  }

  /// Plaka boyutlarını güncelle
  void updatePlateDimensions({
    double? width,
    double? height,
  }) {
    state = state.copyWith(
      plate: state.plate.copyWith(
        width: width ?? state.plate.width,
        height: height ?? state.plate.height,
      ),
    );
  }

  /// Plaka fiyatını güncelle
  void updatePlatePrice(double price) {
    state = state.copyWith(
      plate: state.plate.copyWith(pricePerPlate: price),
    );
  }

  /// Saw kerf güncelle
  void updateSawKerf(double sawKerf) {
    state = state.copyWith(sawKerf: sawKerf);
  }

  /// Hesaplama sonuçlarını kaydet
  void setCalculationResults({
    required List<Part> parts,
    required CuttingPlan cuttingPlan,
  }) {
    state = state.copyWith(
      parts: parts,
      cuttingPlan: cuttingPlan,
    );
  }

  /// Proje adını güncelle
  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  /// Listeye yeni parçalar ekle
  void addParts(List<Part> newParts) {
    if (newParts.isEmpty) return;
    
    // Mevcut parçaları koru ve yenileri ekle
    final updatedParts = [...state.parts, ...newParts];
    
    state = state.copyWith(
      parts: updatedParts,
      // Yeni parça eklendiğinde kesim planı geçersiz kalır, sıfırlasak iyi olur ama
      // kullanıcı "Calculate" diyene kadar eski plan durabilir veya null yapılabilir.
      // Şimdilik sadece parçaları güncelliyoruz.
    );
  }

  /// Projeyi kalıcı olarak kaydet (Hive)
  Future<void> saveProject() async {
    if (_box != null) {
      await _box.put(state.id, state);
    }
  }

  /// Tüm kayıtlı projeleri getir
  List<Project> getAllProjects() {
    if (_box == null) return [];
    return _box.values.toList();
  }

  /// Belirli bir projeyi yükle
  void loadProject(String projectId) {
    if (_box == null) return;
    final project = _box.get(projectId);
    if (project != null) {
      state = project;
    }
  }

  /// Projeyi sil
  Future<void> deleteProject(String projectId) async {
    if (_box != null) {
      await _box.delete(projectId);
    }
  }

  /// Projeyi sıfırla
  void reset() {
    state = Project.initial();
  }

  /// Yeni proje oluştur
  void createNewProject() {
    state = Project.initial();
  }
}

/// Hive Box Provider
final projectBoxProvider = Provider<Box<Project>?>((ref) => null);

/// Proje provider
final projectProvider = StateNotifierProvider<ProjectNotifier, Project>(
  (ref) {
    final box = ref.watch(projectBoxProvider);
    return ProjectNotifier(box: box);
  },
);

/// Tüm projeler listesi provider
final allProjectsProvider = Provider<List<Project>>((ref) {
  final notifier = ref.watch(projectProvider.notifier);
  return notifier.getAllProjects();
});
