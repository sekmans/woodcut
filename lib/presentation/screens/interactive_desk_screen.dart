
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/models/lumber_material.dart';
import '../../domain/enums/part_type.dart';
import '../../domain/enums/edge_type.dart';
import '../../logic/services/plank_calculator.dart';
import '../../logic/providers/project_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_container.dart';
import '../widgets/neon_slider.dart';
import '../widgets/price_tag.dart';
import 'desk_ar_screen.dart';

// --- Local State Providers ---

// Aktif seçim (Tabla mı, Ayak mı?)
final activeSelectionProvider = StateProvider.autoDispose<PartType>((ref) => PartType.tableTop);

// Masa Ölçüleri (cm cinsinden)
final deskDimensionsProvider = StateProvider.autoDispose<Map<String, double>>((ref) {
  return {'width': 120, 'depth': 60, 'height': 75};
});

// Seçilen Malzemeler
final selectedTopMaterialProvider = StateProvider.autoDispose<LumberMaterial?>((ref) => null);
final selectedLegMaterialProvider = StateProvider.autoDispose<LumberMaterial?>((ref) => null);

// Yeni Özellikler State
final selectedThicknessProvider = StateProvider.autoDispose<double>((ref) => 30); // Varsayılan 30mm
final selectedEdgeTypeProvider = StateProvider.autoDispose<EdgeType>((ref) => EdgeType.straight);
final xRayModeProvider = StateProvider.autoDispose<bool>((ref) => false);

// Malzeme tipi seçimi (Panel vs Lumber)
final materialModeProvider = StateProvider.autoDispose<String>((ref) => 'panel');

class InteractiveDeskScreen extends ConsumerStatefulWidget {
  const InteractiveDeskScreen({super.key});

  @override
  ConsumerState<InteractiveDeskScreen> createState() => _InteractiveDeskScreenState();
}

class _InteractiveDeskScreenState extends ConsumerState<InteractiveDeskScreen> {
  final TransformationController _transformationController = TransformationController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final materials = ref.read(lumberMaterialsProvider);
      
      final defaultTop = materials.firstWhere((m) => m.type == LumberType.plank, orElse: () => materials.first);
      ref.read(selectedTopMaterialProvider.notifier).state = defaultTop;
      
      // Default thickness based on material
      ref.read(selectedThicknessProvider.notifier).state = defaultTop.thickness;

      final defaultLeg = materials.firstWhere((m) => m.type == LumberType.structural, orElse: () => materials.first);
      ref.read(selectedLegMaterialProvider.notifier).state = defaultLeg;
    });
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeSelection = ref.watch(activeSelectionProvider);
    final dims = ref.watch(deskDimensionsProvider);
    
    final selectedTop = ref.watch(selectedTopMaterialProvider);
    final selectedLeg = ref.watch(selectedLegMaterialProvider);
    
    final selectedThickness = ref.watch(selectedThicknessProvider);
    final selectedEdge = ref.watch(selectedEdgeTypeProvider);
    final isXRay = ref.watch(xRayModeProvider);
    final materialMode = ref.watch(materialModeProvider);

    if (selectedTop == null || selectedLeg == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: const Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    // Uyarı kontrolü
    bool showSaggingWarning = false;
    if (dims['width']! > 150 && selectedThickness < 25) {
      showSaggingWarning = true;
    }

    final darkTheme = Theme.of(context).copyWith(
      brightness: Brightness.dark,
      iconTheme: const IconThemeData(color: AppColors.textLight),
    );

    return Theme(
      data: darkTheme,
      child: Scaffold(
        backgroundColor: AppColors.backgroundDark, // Koyu Ahşap Arkaplan
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textLight),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: const Text('Masa Tasarımcısı', style: TextStyle(color: AppColors.textLight)),
          actions: [
            // AR Button
            IconButton(
              icon: const Icon(Icons.view_in_ar, color: AppColors.textLight),
              onPressed: _openARMode,
            ),
            // Reset Camera
            IconButton(
              icon: const Icon(Icons.refresh, color: AppColors.textLight),
              onPressed: () {
                _transformationController.value = Matrix4.identity();
              },
            ),
             // Save/Add to Project
            IconButton(
              icon: const Icon(Icons.add_shopping_cart, color: AppColors.textLight),
              onPressed: () {
                _addToProject(context, dims, selectedTop, selectedLeg);
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.backgroundDark,
                  const Color(0xFF1a1a1a),
                ],
              ),
            ),
            child: Column(
              children: [
                // 3D VIEW AREA
                Expanded(
                  flex: 5,
                  child: Stack(
                    children: [
                      InteractiveViewer(
                        transformationController: _transformationController,
                        boundaryMargin: const EdgeInsets.all(double.infinity),
                        minScale: 0.5,
                        maxScale: 4.0,
                        child: Center(
                          child: RepaintBoundary( // Performance optimization
                            child: CustomPaint(
                              size: const Size(double.infinity, double.infinity),
                              painter: RealisticDeskPainter(
                                width: dims['width']!,
                                depth: dims['depth']!,
                                height: dims['height']!,
                                topMaterial: selectedTop,
                                legMaterial: selectedLeg,
                                activePart: activeSelection,
                                overrideThickness: selectedThickness,
                                edgeType: selectedEdge,
                                isXRay: isXRay,
                              ),
                            ),
                          ),
                        ),
                      ),
                      
                      // Üst bilgi paneli (Dimensions) -> Moved down slightly to avoid collision or adjust if needed. 
                      // Actually, the request Skeleton button is Top-Left. 
                      // The current Top-Left has "Üst bilgi paneli (Dimensions)" at top:16, left:16, right:16.
                      // I need to be careful about overlap. 
                      // The previous Dimensions panel uses `Row` with `MainAxisAlignment.spaceAround`. 
                      // I should move the Dimensions panel down or change its layout?
                      // Wait, `InteractiveDeskScreen` has a Dimensions panel at the top.
                      // `CornerShelvesScreen` does NOT have a top dimension panel, it has it in the bottom form.
                      // The user said: "tüm sayfalar ... iskelet özelliğini aynı köşe raf sihirbazındaki gibi yap."
                      // And "aynı ui aynı fonksiyonalite olmalı".
                      // In `InteractiveDeskScreen`, the dimensions are displayed in a GlassContainer at the top.
                      // If I put the Skeleton button at Top-Left, it will overlap with the Dimensions panel if I'm not careful.
                      // But the Dimensions panel spans left:16 to right:16.
                      // I should probably move the Dimensions display to the bottom or right, OR simply push the dimensions panel down?
                      // Or, since the user wants the Skeleton button in the Top-Left, maybe I can incorporate it into the row or push the row down.
                      // Let's look at `CornerShelvesScreen` again. It has the button at Top:12 Left:12.
                      // In `InteractiveDeskScreen`, let's move the Dimensions panel to `top: 60` or similar?
                      // Or maybe I should check if I can just place it below the header. The header is the AppBar.
                      // The `top: 16` is relative to the `Stack` which is in `Expanded` body.
                      
                      // Let's shift the Dimensions panel down to accommodate the Skeleton button if they collide.
                      // However, `InteractiveDeskScreen` dimensions are important.
                      // Let's try to put the Skeleton button Top-Left, and maybe reduce the width of the Dimension panel or move it down.
                      // Moving it down seems safer.
                      
                      Positioned(
                        top: 64, // Shifted down to make room for Skeleton Button
                        left: 16,
                        right: 16,
                        child: GlassContainer(
                          color: Colors.black45,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildDimensionDisplay('Genişlik', '${dims['width']!.toInt()} cm'),
                              _buildDimensionDisplay('Derinlik', '${dims['depth']!.toInt()} cm'),
                              _buildDimensionDisplay('Yükseklik', '${dims['height']!.toInt()} cm'),
                            ],
                          ),
                        ),
                      ),

                      // Warning Badge
                      if (showSaggingWarning)
                        Positioned(
                          top: 80,
                          left: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: const [
                                Icon(Icons.warning_amber_rounded, color: Colors.white, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Sarkma Riski!',
                                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ),

                      // X-Ray Toggle Button
                      Positioned(
                        top: 16,
                        left: 16,
                        child: GlassContainer(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          borderRadius: 8,
                          child: InkWell(
                            onTap: () => ref.read(xRayModeProvider.notifier).state = !isXRay,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isXRay ? Icons.layers_clear : Icons.layers,
                                  color: isXRay ? AppColors.primary : AppColors.textSecondary,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  isXRay ? 'Normal' : 'İskelet',
                                  style: TextStyle(
                                    color: isXRay ? AppColors.primary : AppColors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // CONTROLS AREA
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: ListView(
                      children: [
                        const Text(
                          'Özelleştirme',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Sliders
                        NeonSlider(
                          label: 'Genişlik',
                          value: dims['width']!,
                          min: 80,
                          max: 240,
                          onChanged: (v) => _updateDim('width', v),
                        ),
                        NeonSlider(
                          label: 'Derinlik',
                          value: dims['depth']!,
                          min: 40,
                          max: 120,
                          onChanged: (v) => _updateDim('depth', v),
                        ),
                         NeonSlider(
                          label: 'Yükseklik',
                          value: dims['height']!,
                          min: 40,
                          max: 120,
                          onChanged: (v) => _updateDim('height', v),
                        ),
                        
                        const SizedBox(height: 10),
                        Divider(color: AppColors.secondary.withOpacity(0.5)),
                        const SizedBox(height: 10),

                        // Material Mode Toggle
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Malzeme Tipi',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            SizedBox(
                              width: 150,
                              child: _buildMaterialToggle(materialMode),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        
                        // Kalınlık Seçimi
                        _buildThicknessSelector(selectedThickness),
                        const SizedBox(height: 16),
                        
                        // Kenar Tipi
                        _buildEdgeTypeSelector(selectedEdge),
                        const SizedBox(height: 20),
                        
                        // Malzeme Seçimi
                        _buildMaterialSection('Tabla Malzemesi', Icons.table_restaurant, selectedTop, LumberType.plank),
                        const SizedBox(height: 16),
                        _buildMaterialSection('Ayak Malzemesi', Icons.view_column, selectedLeg, LumberType.structural),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDimensionDisplay(String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialToggle(String currentMode) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildToggleButton('Panel', 'panel', currentMode),
          ),
          Expanded(
            child: _buildToggleButton('Kereste', 'lumber', currentMode),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String label, String value, String current) {
    final isSelected = current == value;
    return GestureDetector(
      onTap: () => ref.read(materialModeProvider.notifier).state = value,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? AppColors.background : AppColors.textSecondary,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildThicknessSelector(double selectedThickness) {
    final thicknesses = [18.0, 24.0, 30.0, 40.0];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tabla Kalınlığı',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: thicknesses.map((t) {
            final isSelected = selectedThickness == t;
            return Expanded(
              child: GestureDetector(
                onTap: () => ref.read(selectedThicknessProvider.notifier).state = t,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary.withOpacity(0.2) : AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.secondary,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Text(
                    '${t.toInt()}mm',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildEdgeTypeSelector(EdgeType selectedEdge) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kenar Tipi',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: EdgeType.values.map((e) {
              final isSelected = selectedEdge == e;
              return GestureDetector(
                onTap: () => ref.read(selectedEdgeTypeProvider.notifier).state = e,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primary.withOpacity(0.2) : AppColors.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.secondary,
                    ),
                  ),
                  child: Text(
                    e.label,
                    style: TextStyle(
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 12,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialSection(String title, IconData icon, LumberMaterial? selected, LumberType filterType) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 80,
          child: Consumer(
            builder: (context, ref, _) {
              final materials = ref.watch(lumberMaterialsProvider);
              final filtered = materials.where((m) => 
                filterType == LumberType.structural 
                  ? m.type == LumberType.structural 
                  : (m.type == LumberType.plank || m.type == LumberType.panel)
              ).toList();

              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final material = filtered[index];
                  final isSelected = selected?.id == material.id;

                  return GestureDetector(
                    onTap: () {
                      if (filterType == LumberType.structural) {
                        ref.read(selectedLegMaterialProvider.notifier).state = material;
                        ref.read(activeSelectionProvider.notifier).state = PartType.leg;
                      } else {
                        ref.read(selectedTopMaterialProvider.notifier).state = material;
                        ref.read(activeSelectionProvider.notifier).state = PartType.tableTop;
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 120,
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.secondary,
                          width: isSelected ? 2 : 1,
                        ),
                        boxShadow: isSelected ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.2),
                            blurRadius: 8,
                          ),
                        ] : null,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            material.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              color: isSelected ? AppColors.primary : AppColors.textPrimary,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Spacer(),
                          Text(
                            '${material.thickness.toInt()}x${material.width.toInt()} mm',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _updateDim(String key, double value) {
    final current = ref.read(deskDimensionsProvider);
    ref.read(deskDimensionsProvider.notifier).state = {
      ...current,
      key: value,
    };
  }

  void _handleTap(BuildContext context, TapUpDetails details) {
    final renderHeight = MediaQuery.of(context).size.height * 0.55; 
    
    if (details.localPosition.dy < renderHeight * 0.45) { 
      ref.read(activeSelectionProvider.notifier).state = PartType.tableTop;
    } else {
      ref.read(activeSelectionProvider.notifier).state = PartType.leg;
    }
  }

  void _openARMode() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DeskARScreen(
          dimensions: ref.read(deskDimensionsProvider),
          topMaterial: ref.read(selectedTopMaterialProvider)!,
          legMaterial: ref.read(selectedLegMaterialProvider)!,
          topThickness: ref.read(selectedThicknessProvider),
        ),
      ),
    );
  }

  void _addToProject(BuildContext context, Map<String, double> dims, LumberMaterial top, LumberMaterial leg) {
    // Override thickness
    final effectiveThickness = ref.read(selectedThicknessProvider);
    final modifiedTop = top.copyWith(thickness: effectiveThickness);

    final parts = PlankCalculator.calculateParts(
      tableWidth: dims['width']!,
      tableDepth: dims['depth']!,
      tableHeight: dims['height']!,
      topMaterial: modifiedTop,
      legMaterial: leg
    );
    
    ref.read(projectProvider.notifier).addParts(parts);
    
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('${parts.length} parça listeye eklendi!'),
      backgroundColor: AppColors.primary,
    ));
  }
}

class RealisticDeskPainter extends CustomPainter {
  final double width;
  final double depth;
  final double height;
  final LumberMaterial topMaterial;
  final LumberMaterial legMaterial;
  final PartType activePart;
  final double overrideThickness;
  final EdgeType edgeType;
  final bool isXRay;

  RealisticDeskPainter({
    required this.width,
    required this.depth,
    required this.height,
    required this.topMaterial,
    required this.legMaterial,
    required this.activePart,
    required this.overrideThickness,
    required this.edgeType,
    required this.isXRay,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final isoW = (width + depth) * 1.5;
    final isoH = (width + depth) * 0.5 + height;
    
    final scaleX = (size.width - 40) / isoW;
    final scaleY = (size.height - 40) / isoH;
    
    double scale = scaleX < scaleY ? scaleX : scaleY;
    if (scale < 0.5) scale = 0.5;
    if (scale > 3.0) scale = 3.0;
    
    Offset iso(double x, double y, double z) {
      final px = (x - y) * 0.866; 
      final py = (x + y) * 0.5 - z; 
      return Offset(cx + px * scale, cy + py * scale + (height * scale * 0.4));
    }
    
    final paintStroke = Paint()
      ..style = PaintingStyle.stroke
      ..color = AppColors.primary.withOpacity(0.8)
      ..strokeWidth = 1.5;
    
    // Renk paleti (Cyber Dark)
    final topColor = activePart == PartType.tableTop 
        ? AppColors.primary.withOpacity(0.6) 
        : const Color(0xFF3d5c38);
    final legColor = activePart == PartType.leg 
        ? AppColors.primary.withOpacity(0.6) 
        : const Color(0xFF2d4428);

    // --- AYAKLAR ---
    final legPaint = Paint()..color = legColor..style = PaintingStyle.fill;
    
    double legW = legMaterial.width / 10;
    double legD = legMaterial.thickness / 10;
    double topThickCm = overrideThickness / 10;
    double legH = height - topThickCm;
    
    double tw = width / 2;
    double td = depth / 2;
    
    // Legs
    _drawBox(canvas, iso, x: -tw, y: td - legD, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke);
    _drawBox(canvas, iso, x: tw - legW, y: td - legD, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke);
    _drawBox(canvas, iso, x: tw - legW, y: -td, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke);
    _drawBox(canvas, iso, x: -tw, y: -td, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke);

    // --- SKELETON (APRONS) ---
    if (isXRay || true) {
      final apronPaint = Paint()..style = PaintingStyle.fill..color = const Color(0xFF1a2a17);
      double apronThick = 2.0;
      double apronHeight = 8.0;
      double inset = 0.5;

      double legClearanceX = width - (2 * legW);
      double legClearanceY = depth - (2 * legD);
      double startZ = legH - apronHeight;

      // X Yönü kayıtları
      _drawBox(canvas, iso, 
        x: -tw + legW, y: td - legD + inset, z: startZ, 
        w: legClearanceX, d: apronThick, h: apronHeight, 
        fill: apronPaint, stroke: paintStroke
      );
      _drawBox(canvas, iso, 
        x: -tw + legW, y: -td + legD - inset - apronThick, z: startZ, 
        w: legClearanceX, d: apronThick, h: apronHeight, 
        fill: apronPaint, stroke: paintStroke
      );
      
      // Y Yönü kayıtları
      _drawBox(canvas, iso, 
        x: -tw + legW - inset - apronThick, y: -td + legD, z: startZ, 
        w: apronThick, d: legClearanceY, h: apronHeight, 
        fill: apronPaint, stroke: paintStroke
      );
       _drawBox(canvas, iso, 
        x: tw - legW + inset, y: -td + legD, z: startZ, 
        w: apronThick, d: legClearanceY, h: apronHeight, 
        fill: apronPaint, stroke: paintStroke
      );
    }

    // --- TABLA ---
    final effectiveTopPaint = Paint()
      ..color = isXRay ? topColor.withOpacity(0.4) : topColor
      ..style = PaintingStyle.fill;
    
    _drawTableTop(canvas, iso, 
      w: width, d: depth, h: topThickCm, 
      legH: legH, 
      fill: effectiveTopPaint, stroke: paintStroke
    );

    // Plank Çizgileri (Dikey - Kereste birleşim simülasyonu)
    if (topMaterial.type == LumberType.plank && !isXRay && edgeType != EdgeType.liveEdge) {
      final linePaint = Paint()..color = AppColors.primary.withOpacity(0.3)..strokeWidth = 1;
      double pW = topMaterial.width / 10;
      int count = (width / pW).ceil();
      for (int i = 1; i < count; i++) {
        double currentX = -(width/2) + (i * pW);
        if (currentX >= (width/2)) break;
        
        Offset p1 = iso(currentX, -(depth/2), legH + topThickCm);
        Offset p2 = iso(currentX, (depth/2), legH + topThickCm);
        canvas.drawLine(p1, p2, linePaint);
      }
    }
  }

  void _drawTableTop(Canvas canvas, Function iso, {
    required double w, required double d, required double h, required double legH,
    required Paint fill, required Paint stroke
  }) {
    final halfW = w / 2;
    final halfD = d / 2;
    
    final zA = legH;
    final zB = legH + h;
    
    if (edgeType == EdgeType.chamfer) {
      double cmd = 1.0;
      if (cmd > h/2) cmd = h/2;
      
      final p4 = iso(-halfW + cmd, -halfD + cmd, zB);
      final p5 = iso(halfW - cmd, -halfD + cmd, zB);
      final p6 = iso(halfW - cmd, halfD - cmd, zB);
      final p7 = iso(-halfW + cmd, halfD - cmd, zB);
      
      final p0 = iso(-halfW, -halfD, zA);
      final p1 = iso(halfW, -halfD, zA);
      final p2 = iso(halfW, halfD, zA);
      final p3 = iso(-halfW, halfD, zA);
      
      // ÜST YÜZ
      final pathTop = Path()..moveTo(p4.dx, p4.dy)..lineTo(p5.dx, p5.dy)..lineTo(p6.dx, p6.dy)..lineTo(p7.dx, p7.dy)..close();
      canvas.drawPath(pathTop, fill);
      canvas.drawPath(pathTop, stroke);
      
      // YAN YÜZLER
      final pathFront = Path()
        ..moveTo(p2.dx, p2.dy)
        ..lineTo(p3.dx, p3.dy)
        ..lineTo(p7.dx, p7.dy)
        ..lineTo(p6.dx, p6.dy)
        ..close();
      
      if (!isXRay) canvas.drawPath(pathFront, Paint()..color=Colors.black.withOpacity(0.2)..style=PaintingStyle.fill);
      canvas.drawPath(pathFront, fill);
      canvas.drawPath(pathFront, stroke);
      
      final pathRight = Path()
        ..moveTo(p1.dx, p1.dy) 
        ..lineTo(p2.dx, p2.dy)
        ..lineTo(p6.dx, p6.dy)
        ..lineTo(p5.dx, p5.dy)
        ..close();
        
      if (!isXRay) canvas.drawPath(pathRight, Paint()..color=Colors.black.withOpacity(0.1)..style=PaintingStyle.fill);
      canvas.drawPath(pathRight, fill);
      canvas.drawPath(pathRight, stroke);
      
      return; 
    } 
    else if (edgeType == EdgeType.liveEdge) {
      final p4 = iso(-halfW, -halfD, zB);
      final p5 = iso(halfW, -halfD, zB);
      
      final pathTop = Path();
      pathTop.moveTo(p4.dx, p4.dy);
      pathTop.lineTo(p5.dx, p5.dy);
      
      final p6_start = iso(halfW, halfD, zB);
      
      double waveAmp = 2.0;
      
      pathTop.lineTo(p6_start.dx, p6_start.dy);
      
      for (int i = 1; i <= 5; i++) {
        double t = i / 6.0;
        double curX = halfW - (w * t);
        double curY = halfD + (i % 2 == 0 ? waveAmp : -waveAmp); 
        Offset p = iso(curX, curY, zB);
        pathTop.lineTo(p.dx, p.dy);
      }
      
      final p7 = iso(-halfW, halfD, zB);
      pathTop.lineTo(p7.dx, p7.dy);
      
      pathTop.close();
      
      canvas.drawPath(pathTop, fill);
      canvas.drawPath(pathTop, stroke);
      
      final p1 = iso(halfW, -halfD, zA);
      final p2 = iso(halfW, halfD, zA);
      final pathRight = Path()..moveTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy)..lineTo(p6_start.dx, p6_start.dy)..lineTo(p5.dx, p5.dy)..close();
      if (!isXRay) canvas.drawPath(pathRight, Paint()..color=Colors.black.withOpacity(0.1)..style=PaintingStyle.fill);
      canvas.drawPath(pathRight, fill);
      canvas.drawPath(pathRight, stroke);
      
      return;
    }
  
    // Default (Straight)
    _drawBox(canvas, iso, 
      x: -halfW, y: -halfD, z: legH, 
      w: w, d: d, h: h, 
      fill: fill, stroke: stroke
    );
  }

  void _drawBox(Canvas canvas, Function iso, {
    required double x, required double y, required double z,
    required double w, required double d, required double h,
    required Paint fill, required Paint stroke
  }) {
    final p1 = iso(x+w, y, z);
    final p2 = iso(x+w, y+d, z);
    final p3 = iso(x, y+d, z);
    final p4 = iso(x, y, z+h);
    final p5 = iso(x+w, y, z+h);
    final p6 = iso(x+w, y+d, z+h);
    final p7 = iso(x, y+d, z+h);

    final path = Path();

    // ÜST YÜZ
    path.moveTo(p4.dx, p4.dy);
    path.lineTo(p5.dx, p5.dy);
    path.lineTo(p6.dx, p6.dy);
    path.lineTo(p7.dx, p7.dy);
    path.close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
    path.reset();
    
    // ÖN SAĞ YÜZ
    path.moveTo(p1.dx, p1.dy);
    path.lineTo(p2.dx, p2.dy);
    path.lineTo(p6.dx, p6.dy);
    path.lineTo(p5.dx, p5.dy);
    path.close();
    if (!isXRay) {
      final shade1 = Paint()..color = Colors.black.withOpacity(0.15)..style = PaintingStyle.fill;
      canvas.drawPath(path, shade1);
    }
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
    path.reset();

    // ÖN SOL YÜZ
    path.moveTo(p3.dx, p3.dy);
    path.lineTo(p2.dx, p2.dy);
    path.lineTo(p6.dx, p6.dy);
    path.lineTo(p7.dx, p7.dy);
    path.close();
    if (!isXRay) {
      final shade2 = Paint()..color = Colors.black.withOpacity(0.25)..style = PaintingStyle.fill;
      canvas.drawPath(path, shade2);
    }
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(RealisticDeskPainter oldDelegate) {
    return oldDelegate.width != width ||
           oldDelegate.depth != depth ||
           oldDelegate.height != height ||
           oldDelegate.topMaterial != topMaterial ||
           oldDelegate.legMaterial != legMaterial ||
           oldDelegate.activePart != activePart ||
           oldDelegate.overrideThickness != overrideThickness ||
           oldDelegate.edgeType != edgeType ||
           oldDelegate.isXRay != isXRay;
  }
}
