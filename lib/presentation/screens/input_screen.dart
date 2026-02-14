import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../logic/providers/project_provider.dart';
import '../../logic/providers/calculation_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/input_form.dart';
import '../widgets/classic_shelf_painter.dart'; // Added
import 'result_screen.dart';

/// Girdi ekranı - Serbest Kesim (Klasik)
/// 3D Görselleştirme + Cam Kontrol Paneli Layout
class InputScreen extends ConsumerStatefulWidget {
  const InputScreen({super.key});

  @override
  ConsumerState<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends ConsumerState<InputScreen> {
  final TransformationController _transformationController = TransformationController();
  
  // Visualization State (CM units)
  double _visWidth = 60;
  double _visHeight = 100;
  double _visDepth = 30;
  double _visThickness = 1.8;
  int _visShelfCount = 2;
  double? _visShelfSpacing; // New
  bool _isXRay = false;

  @override
  Widget build(BuildContext context) {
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
          SnackBar(
            content: Text(next.message),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    final calculationState = ref.watch(calculationProvider);

    final darkTheme = Theme.of(context).copyWith(
      brightness: Brightness.dark,
      iconTheme: const IconThemeData(color: AppColors.textLight),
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
          title: const Text('Klasik Raf Hesaplama', style: TextStyle(color: AppColors.textLight)),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                   // Header removed from body as it is now in AppBar
                // 1. Üst Kısım - 3D Görselleştirme
                Expanded(
                  flex: 4,
                  child: Stack(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.background,
                              Color(0xFFe7e0d3), 
                            ],
                          ),
                        ),
                        child: ClipRRect(
                          child: InteractiveViewer(
                            transformationController: _transformationController,
                            minScale: 0.5,
                            maxScale: 4.0,
                            child: CustomPaint(
                              painter: ClassicShelfPainter(
                                width: _visWidth,
                                height: _visHeight,
                                depth: _visDepth,
                                thickness: _visThickness,
                                shelfCount: _visShelfCount,
                                shelfSpacing: _visShelfSpacing,
                                isXRay: _isXRay,
                              ),
                              size: Size.infinite,
                            ),
                          ),
                        ),
                      ),
                      // X-Ray Toggle Button
                      Positioned(
                        top: 12,
                        left: 12,
                        child: GlassContainer(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          borderRadius: 8,
                          child: InkWell(
                            onTap: () => setState(() => _isXRay = !_isXRay),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _isXRay ? Icons.layers_clear : Icons.layers,
                                  color: _isXRay ? AppColors.primary : AppColors.textSecondary,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _isXRay ? 'Normal' : 'İskelet',
                                  style: TextStyle(
                                    color: _isXRay ? AppColors.primary : AppColors.textSecondary,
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
                /// Girdi ekranı - Serbest Kesim (Klasik)
                // 2. Alt Kısım - Kontrol Paneli
                ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.55,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.glassBackground,
                        border: Border(
                          top: BorderSide(color: AppColors.secondary.withOpacity(0.5)),
                        ),
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(
                          left: 16, 
                          right: 16, 
                          top: 24, 
                          bottom: 80 
                        ),
                        child: InputForm(
                          onValuesChanged: ({
                            required double width, 
                            required double height, 
                            required double depth, 
                            required double thickness, 
                            required int shelfCount, 
                            double? shelfSpacing,
                          }) {
                              setState(() {
                                _visWidth = width;
                                _visHeight = height;
                                _visDepth = depth;
                                _visThickness = thickness;
                                _visShelfCount = shelfCount;
                                _visShelfSpacing = shelfSpacing;
                              });
                          },
                          onCalculate: ({
                            required double width,
                            required double height,
                            required double depth,
                            required int shelfCount,
                            required double thickness,
                            required double plateWidth,
                            required double plateHeight,
                            required double platePrice,
                            required double sawKerf,
                            required bool topEdge,
                            required bool bottomEdge,
                            required bool leftEdge,
                            required bool rightEdge,
                            double? shelfSpacing,
                          }) {
                            final projectNotifier = ref.read(projectProvider.notifier);
                            projectNotifier.updateDimensions(
                              width: width,
                              height: height,
                              depth: depth,
                            );
                            projectNotifier.updateShelfCount(shelfCount);
                            projectNotifier.updateMaterialThickness(thickness);
                            projectNotifier.updatePlateDimensions(
                              width: plateWidth,
                              height: plateHeight,
                            );
                            projectNotifier.updatePlatePrice(platePrice);
                            projectNotifier.updateSawKerf(sawKerf);

                            // Hesapla
                            ref.read(calculationProvider.notifier).calculate(
                              topEdge: topEdge,
                              bottomEdge: bottomEdge,
                              leftEdge: leftEdge,
                              rightEdge: rightEdge,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          
          // Loading Overlay
          if (calculationState is CalculationLoading)
            Container(
              color: Colors.black54,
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
}


