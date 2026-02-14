import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/models/tv_unit_recipe.dart';
import '../../domain/enums/tv_unit_style.dart';
import '../../logic/providers/tv_unit_scenario.dart';
import '../../logic/providers/project_provider.dart';
import '../../logic/providers/calculation_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/neon_slider.dart';
import '../widgets/tv_unit_schematic_painter.dart';
import 'result_screen.dart';

// --- Local UI Providers ---
final tvUnitRecipeProvider = StateProvider.autoDispose<TvUnitRecipe>((ref) {
  return TvUnitRecipe(
    id: const Uuid().v4(),
    width: 160,
    height: 45,
    depth: 40,
    style: TvUnitStyle.modernConsole,
    plateWidth: 121,
    plateHeight: 280,
    hasDoors: true,
    doorCount: 3,
    thickness: 18.0,
  );
});

final xRayModeProvider = StateProvider.autoDispose<bool>((ref) => false);

class TvUnitDesignerScreen extends ConsumerStatefulWidget {
  const TvUnitDesignerScreen({super.key});

  @override
  ConsumerState<TvUnitDesignerScreen> createState() => _TvUnitDesignerScreenState();
}

class _TvUnitDesignerScreenState extends ConsumerState<TvUnitDesignerScreen> {
  final TransformationController _transformationController = TransformationController();
  final _formKey = GlobalKey<FormState>();

  // Controllers for Manual Panel Dimensions
  late final TextEditingController _plateWidthController;
  late final TextEditingController _plateHeightController;
  late final TextEditingController _thicknessController;

  @override
  void initState() {
    super.initState();
    final recipe = ref.read(tvUnitRecipeProvider);
    _plateWidthController = TextEditingController(text: recipe.plateWidth.toInt().toString());
    _plateHeightController = TextEditingController(text: recipe.plateHeight.toInt().toString());
    _thicknessController = TextEditingController(text: recipe.thickness.toInt().toString());
  }

  @override
  void dispose() {
    _transformationController.dispose();
    _plateWidthController.dispose();
    _plateHeightController.dispose();
    _thicknessController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipe = ref.watch(tvUnitRecipeProvider);
    final isXRay = ref.watch(xRayModeProvider);

    // Listen for calculation success to navigate to ResultScreen
    ref.listen<CalculationState>(calculationProvider, (previous, next) {
      if (next is CalculationSuccess) {
        final project = ref.read(projectProvider);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              parts: next.parts,
              cuttingPlan: next.cuttingPlan,
              plateWidth: project.plate.width,
              plateHeight: project.plate.height,
            ),
          ),
        );
      } else if (next is CalculationError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.message), backgroundColor: AppColors.error),
        );
      }
    });

    final calculationState = ref.watch(calculationProvider);
    final isLoading = calculationState is CalculationLoading;

    final darkTheme = Theme.of(context).copyWith(
      brightness: Brightness.dark,
    );

    return Theme(
      data: darkTheme,
      child: Scaffold(
        backgroundColor: AppColors.backgroundDark,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.textLight),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: const Text('TV Ünitesi Tasarımcısı', style: TextStyle(color: AppColors.textLight)),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh, color: AppColors.textLight),
              onPressed: () => _transformationController.value = Matrix4.identity(),
            ),
          ],
        ),
        body: SafeArea(
          child: Stack(
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // 3D PREVIEW
                    Expanded(
                      flex: 4,
                      child: Stack(
                        children: [
                          InteractiveViewer(
                            transformationController: _transformationController,
                            boundaryMargin: const EdgeInsets.all(double.infinity),
                            minScale: 0.5,
                            maxScale: 4.0,
                            child: Center(
                              child: CustomPaint(
                                size: const Size(double.infinity, double.infinity),
                                painter: TvUnitSchematicPainter(
                                  width: recipe.width,
                                  height: recipe.height,
                                  depth: recipe.depth,
                                  style: recipe.style,
                                  hasDrawers: recipe.hasDrawers,
                                  hasDoors: recipe.hasDoors,
                                  doorCount: recipe.doorCount,
                                  isXRay: isXRay,
                                ),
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

                    // CONTROLS
                    Expanded(
                      flex: 5,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: const BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                        ),
                        child: ListView(
                          children: [
                            const Text('Ünite Ölçüleri & Stil', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                            const SizedBox(height: 12),
                            
                            _buildStyleSelector(recipe),
                            const SizedBox(height: 16),

                            NeonSlider(
                              label: 'Genişlik (cm)',
                              value: recipe.width,
                              min: 100, max: 240,
                              onChanged: (v) => _updateRecipe(recipe.copyWith(width: v)),
                            ),
                            NeonSlider(
                              label: 'Yükseklik (cm)',
                              value: recipe.height,
                              min: 30, max: 80,
                              onChanged: (v) => _updateRecipe(recipe.copyWith(height: v)),
                            ),
                            NeonSlider(
                              label: 'Derinlik (cm)',
                              value: recipe.depth,
                              min: 30, max: 60,
                              onChanged: (v) => _updateRecipe(recipe.copyWith(depth: v)),
                            ),

                            Row(
                              children: [
                                Expanded(
                                  child: SwitchListTile(
                                    contentPadding: EdgeInsets.zero,
                                    title: const Text('Kapaklar', style: TextStyle(fontSize: 14)),
                                    value: recipe.hasDoors,
                                    onChanged: (v) => _updateRecipe(recipe.copyWith(hasDoors: v, hasDrawers: !v)),
                                    activeColor: AppColors.primary,
                                  ),
                                ),
                                if (recipe.hasDoors)
                                  SizedBox(width: 90, child: _buildDoorCountPicker(recipe)),
                              ],
                            ),
                            
                            const Divider(color: Colors.white12, height: 32),
                            const Text('Masif Panel Ölçüleri (Manual)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                            const SizedBox(height: 12),
                            
                            _buildPanelInputs(),
                            
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: isLoading ? null : _calculateResult,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.background,
                                padding: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Text(
                                isLoading ? 'HESAPLANIYOR...' : 'KESİM PLANI OLUŞTUR', 
                                style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1)
                              ),
                            ),
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (isLoading)
                Container(
                  color: Colors.black.withOpacity(0.5),
                  child: const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPanelInputs() {
    return Row(
      children: [
        Expanded(child: _buildManualTextField('En (cm)', _plateWidthController)),
        const SizedBox(width: 12),
        Expanded(child: _buildManualTextField('Boy (cm)', _plateHeightController)),
        const SizedBox(width: 12),
        Expanded(child: _buildManualTextField('Kalınlık (mm)', _thicknessController)),
      ],
    );
  }

  Widget _buildManualTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.backgroundDark.withOpacity(0.5),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          ),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: (v) => (v == null || v.isEmpty) ? 'Gerekli' : null,
          onChanged: (v) {
             if (v.isNotEmpty) {
               final val = double.tryParse(v) ?? 0;
               final r = ref.read(tvUnitRecipeProvider);
               if (controller == _plateWidthController) _updateRecipe(r.copyWith(plateWidth: val));
               if (controller == _plateHeightController) _updateRecipe(r.copyWith(plateHeight: val));
               if (controller == _thicknessController) _updateRecipe(r.copyWith(thickness: val));
             }
          },
        ),
      ],
    );
  }

  Widget _buildStyleSelector(TvUnitRecipe recipe) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: TvUnitStyle.values.map((s) {
          final isSelected = recipe.style == s;
          return GestureDetector(
            onTap: () => _updateRecipe(recipe.copyWith(style: s)),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isSelected ? AppColors.primary : AppColors.secondary),
              ),
              child: Text(
                s.label,
                style: TextStyle(
                  color: isSelected ? AppColors.background : AppColors.textSecondary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDoorCountPicker(TvUnitRecipe recipe) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(Icons.remove_circle_outline, size: 20, color: AppColors.primary),
          onPressed: recipe.doorCount > 1 ? () => _updateRecipe(recipe.copyWith(doorCount: recipe.doorCount - 1)) : null,
        ),
        const SizedBox(width: 8),
        Text('${recipe.doorCount}', style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(width: 8),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(Icons.add_circle_outline, size: 20, color: AppColors.primary),
          onPressed: recipe.doorCount < 6 ? () => _updateRecipe(recipe.copyWith(doorCount: recipe.doorCount + 1)) : null,
        ),
      ],
    );
  }

  void _updateRecipe(TvUnitRecipe newRecipe) {
    ref.read(tvUnitRecipeProvider.notifier).state = newRecipe;
  }

  void _calculateResult() {
    if (_formKey.currentState!.validate()) {
      final recipe = ref.read(tvUnitRecipeProvider);
      final scenario = ref.read(tvUnitScenarioProvider.notifier);
      
      // Update Project Plate Dimensions
      ref.read(projectProvider.notifier).updatePlateDimensions(
        width: recipe.plateWidth * 10,
        height: recipe.plateHeight * 10,
      );

      final parts = scenario.generateParts(recipe);
      
      // Trigger calculation
      ref.read(calculationProvider.notifier).calculateWithParts(parts);
    }
  }
}

