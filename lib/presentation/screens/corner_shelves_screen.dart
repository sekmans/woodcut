import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/scenarios/corner_shelves_scenario.dart';
import '../../logic/providers/calculation_provider.dart';
import '../../logic/providers/project_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_container.dart';
import '../widgets/neon_slider.dart';
import 'result_screen.dart';

class CornerShelvesScreen extends ConsumerStatefulWidget {
  const CornerShelvesScreen({super.key});

  @override
  ConsumerState<CornerShelvesScreen> createState() => _CornerShelvesScreenState();
}

class _CornerShelvesScreenState extends ConsumerState<CornerShelvesScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers with default values from scenario
  final _heightController = TextEditingController(text: '240');
  final _widthAController = TextEditingController(text: '90');
  final _depthAController = TextEditingController(text: '35');
  final _widthBController = TextEditingController(text: '103');
  final _depthBController = TextEditingController(text: '20');
  final _shelfCountController = TextEditingController(text: '7');
  
  // Plate Dimensions
  final _plateWidthController = TextEditingController(text: '121');
  final _plateHeightController = TextEditingController(text: '295');
  final _thicknessController = TextEditingController(text: '18');

  // X-Ray Mode State
  bool _isXRay = false;

  @override
  void dispose() {
    _heightController.dispose();
    _widthAController.dispose();
    _depthAController.dispose();
    _widthBController.dispose();
    _depthBController.dispose();
    _shelfCountController.dispose();
    _plateWidthController.dispose();
    _plateHeightController.dispose();
    _thicknessController.dispose();
    super.dispose();
  }

  void _calculate() {
    if (_formKey.currentState!.validate()) {
      // Parse inputs
      final height = double.parse(_heightController.text);
      final widthA = double.parse(_widthAController.text);
      final depthA = double.parse(_depthAController.text);
      final widthB = double.parse(_widthBController.text);
      final depthB = double.parse(_depthBController.text);
      final shelfCount = int.parse(_shelfCountController.text);
      
      // Parse plate dimensions (cm -> convert to mm)
      final plateW = double.parse(_plateWidthController.text);
      final plateH = double.parse(_plateHeightController.text);
      final thickness = double.parse(_thicknessController.text);

      // Validate plate dimensions safe range
      if (plateW <= 0 || plateH <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Geçersiz plaka boyutu'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      // Update Project Plate Dimensions
      ref.read(projectProvider.notifier).updatePlateDimensions(
        width: plateW * 10,  // cm -> mm
        height: plateH * 10, // cm -> mm
      );

      // Create scenario
      final scenario = CornerShelvesScenario(
        height: height,
        widthA: widthA,
        depthA: depthA,
        widthB: widthB,
        depthB: depthB,
        shelfCount: shelfCount,
        thickness: thickness,
      );

      // Generate parts
      final parts = scenario.generateParts();

      // Trigger calculation
      ref.read(calculationProvider.notifier).calculateWithParts(parts);
    }
  }

  @override
  void initState() {
    super.initState();
    // Add listeners to update UI on text change
    _widthAController.addListener(_onInputChanged);
    _depthAController.addListener(_onInputChanged);
    _widthBController.addListener(_onInputChanged);
    _depthBController.addListener(_onInputChanged);
    _heightController.addListener(_onInputChanged);
    _shelfCountController.addListener(_onInputChanged);
    _thicknessController.addListener(_onInputChanged);
  }

  void _onInputChanged() {
    setState(() {});
  }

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
          SnackBar(content: Text(next.message), backgroundColor: AppColors.error),
        );
      }
    });

    final calculationState = ref.watch(calculationProvider);
    final isLoading = calculationState is CalculationLoading;

    // Parse values for visualization (safe parse)
    double height = double.tryParse(_heightController.text) ?? 240;
    double widthA = double.tryParse(_widthAController.text) ?? 90;
    double depthA = double.tryParse(_depthAController.text) ?? 35;
    double widthB = double.tryParse(_widthBController.text) ?? 103;
    double depthB = double.tryParse(_depthBController.text) ?? 20;
    int shelfCount = int.tryParse(_shelfCountController.text) ?? 7;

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
          title: const Text('Köşe Raf Sihirbazı', style: TextStyle(color: AppColors.textLight)),
        ),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // 3D Görselleştirme Alanı (Üst)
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
                              Color(0xFFe7e0d3), // Warm darkened cream
                            ],
                          ),
                        ),
                        child: ClipRRect(
                          child: InteractiveViewer(
                            minScale: 0.5,
                            maxScale: 4.0,
                            child: CustomPaint(
                              size: Size.infinite,
                              painter: IsometricCornerShelfPainter(
                                height: height,
                                widthA: widthA,
                                depthA: depthA,
                                widthB: widthB,
                                depthB: depthB,
                                shelfCount: shelfCount,
                                isXRay: _isXRay,
                              ),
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
                      // Zoom hint
                      const Positioned(
                        bottom: 12,
                        right: 12,
                        child: Text(
                          '🔍 Yakınlaştır: Pinch',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Alt Cam Panel (Kontroller)
                ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.glassBackground,
                        border: Border(
                          top: BorderSide(color: AppColors.secondary.withOpacity(0.5)),
                        ),
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(16),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _buildSectionTitle('1. Karşı Duvar (Modül A)'),
                              Row(
                                children: [
                                  Expanded(child: _buildInput('Genişlik', _widthAController, 'cm')),
                                  const SizedBox(width: 12),
                                  Expanded(child: _buildInput('Derinlik', _depthAController, 'cm')),
                                ],
                              ),
                              const SizedBox(height: 20),
                              
                              _buildSectionTitle('2. Sağ Duvar (Modül B)'),
                              Row(
                                children: [
                                  Expanded(child: _buildInput('Genişlik', _widthBController, 'cm')),
                                  const SizedBox(width: 12),
                                  Expanded(child: _buildInput('Derinlik', _depthBController, 'cm')),
                                ],
                              ),
                              const SizedBox(height: 20),
                              
                              _buildSectionTitle('3. Ortak Ölçüler'),
                              Row(
                                children: [
                                  Expanded(child: _buildInput('Yükseklik', _heightController, 'cm')),
                                  const SizedBox(width: 12),
                                  Expanded(child: _buildInput('Raf Sayısı', _shelfCountController, '', isInt: true)),
                                ],
                              ),
                              const SizedBox(height: 20),

                              _buildSectionTitle('4. Plaka Ölçüleri'),
                              Row(
                                children: [
                                  Expanded(child: _buildInput('Plaka En', _plateWidthController, 'cm')),
                                  const SizedBox(width: 12),
                                  Expanded(child: _buildInput('Plaka Boy', _plateHeightController, 'cm')),
                                  const SizedBox(width: 12),
                                  Expanded(child: _buildInput('Kalınlık', _thicknessController, 'mm')),
                                ],
                              ),
                              const SizedBox(height: 24),

                              ElevatedButton(
                                onPressed: isLoading ? null : _calculate,
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: AppColors.background,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'HESAPLA',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (isLoading)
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

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController controller, String suffix, {bool isInt = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: TextInputType.numberWithOptions(decimal: !isInt),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                suffixText: suffix,
                suffixStyle: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return 'Gerekli';
                final n = double.tryParse(value);
                if (n == null) return 'Geçersiz';
                if (n <= 0) return '> 0';
                return null;
              },
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class IsometricCornerShelfPainter extends CustomPainter {
  final double height;
  final double widthA;
  final double depthA;
  final double widthB;
  final double depthB;
  final int shelfCount;
  final bool isXRay;

  IsometricCornerShelfPainter({
    required this.height,
    required this.widthA,
    required this.depthA,
    required this.widthB,
    required this.depthB,
    required this.shelfCount,
    this.isXRay = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    // 1. Calculate Scale
    Offset project(double x, double y, double z) {
      final double isoX = (x - y) * 0.866;
      final double isoY = (x + y) * 0.5 - z;
      return Offset(isoX, isoY);
    }
    
    final points = [
      project(0, 0, 0),
      project(0, widthA, height),
      project(widthB, 0, height),
      project(widthB, 0, 0),
      project(0, widthA, 0),
      project(-20, widthA, 0),
      project(-20, widthA, height),
      project(widthB, -20, 0),
      project(0, widthA + 25, 0),
    ];
    
    double minX = double.infinity, maxX = -double.infinity;
    double minY = double.infinity, maxY = -double.infinity;
    
    for (var p in points) {
      if (p.dx < minX) minX = p.dx;
      if (p.dx > maxX) maxX = p.dx;
      if (p.dy < minY) minY = p.dy;
      if (p.dy > maxY) maxY = p.dy;
    }
    
    final contentW = maxX - minX;
    final contentH = maxY - minY;
    
    final padding = 60.0;
    final scaleX = (size.width - padding) / contentW;
    final scaleY = (size.height - padding) / contentH;
    final scale = scaleX < scaleY ? scaleX : scaleY;
    
    final scaledCenterX = (minX + maxX) / 2;
    final scaledCenterY = (minY + maxY) / 2;
    
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    canvas.translate(-scaledCenterX, -scaledCenterY);

    // --- Drawing (Cyber Dark Colors) ---
    
    Paint woodTop, woodSide, woodFront, sidePanelTop, sidePanelSide, sidePanelFront;
    final Paint outline;

    if (isXRay) {
      woodTop = Paint()..color = AppColors.primary.withOpacity(0.2);
      woodSide = Paint()..color = AppColors.primary.withOpacity(0.15);
      woodFront = Paint()..color = AppColors.primary.withOpacity(0.1);
      
      sidePanelTop = Paint()..color = AppColors.primary.withOpacity(0.25);
      sidePanelSide = Paint()..color = AppColors.primary.withOpacity(0.2);
      sidePanelFront = Paint()..color = AppColors.primary.withOpacity(0.15);

      outline = Paint()
        ..color = AppColors.primary.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
    } else {
      woodTop = Paint()..color = const Color(0xFF8d6e63); // Wood Brown
      woodSide = Paint()..color = const Color(0xFF6d4c41);
      woodFront = Paint()..color = const Color(0xFF5d4037);
      
      sidePanelTop = Paint()..color = const Color(0xFF795548);
      sidePanelSide = Paint()..color = const Color(0xFF5d4037);
      sidePanelFront = Paint()..color = const Color(0xFF4e342e);

      outline = Paint()
        ..color = AppColors.primary.withOpacity(0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1;
    }

    const thick = 1.8;

    // --- Draw Side Panels First ---
    
    _drawBox(canvas, project, 
        0, 0, 0, 
        thick, widthA, height, 
        sidePanelTop, sidePanelSide, sidePanelFront, outline);
    
    _drawBox(canvas, project, 
        depthA - thick, 0, 0, 
        thick, widthA, height, 
        sidePanelTop, sidePanelSide, sidePanelFront, outline);

    if (widthB > depthA) {
      _drawBox(canvas, project, 
          depthA, 0, 0, 
          (widthB - depthA), thick, height, 
          sidePanelTop, sidePanelSide, sidePanelFront, outline);
    }
    
    if (widthB > depthA) {
      _drawBox(canvas, project, 
          depthA, depthB - thick, 0, 
          (widthB - depthA), thick, height, 
          sidePanelTop, sidePanelSide, sidePanelFront, outline);
    }

    // --- Draw Shelves ---
    final space = (height - (shelfCount * thick)) / (shelfCount - 1);
    
    for (int i = 0; i < shelfCount; i++) {
        double z = i * (space + thick);
        if (i == shelfCount -1) z = height - thick;
        
        _drawBox(canvas, project, 
            thick, 0, z, 
            depthA - (2 * thick), widthA, thick, 
            woodTop, woodSide, woodFront, outline);
            
        if (widthB > depthA) {
             _drawBox(canvas, project, 
                depthA, thick, z, 
                (widthB - depthA), depthB - (2 * thick), thick, 
                woodTop, woodSide, woodFront, outline);
        }
    }

    // --- Dimension Labels ---
    
    final hStart = project(-15, widthA, 0);
    final hEnd = project(-15, widthA, height);
    final dimPaint = Paint()
      ..color = AppColors.textSecondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawLine(hStart, hEnd, dimPaint);
    
    canvas.drawLine(project(-18, widthA, 0), project(-12, widthA, 0), dimPaint);
    canvas.drawLine(project(-18, widthA, height), project(-12, widthA, height), dimPaint);
    
    _drawDimensionText(canvas, '${height.toInt()} cm', 
        project(-20, widthA, height / 2), isVertical: true);
    
    final wAStart = project(0, widthA + 15, 0);
    final wAEnd = project(depthA, widthA + 15, 0);
    canvas.drawLine(wAStart, wAEnd, dimPaint);
    _drawDimensionText(canvas, '${depthA.toInt()} cm', 
        project(depthA / 2, widthA + 20, 0));
    
    if (widthB > depthA) {
      final wBStart = project(depthA, -15, 0);
      final wBEnd = project(widthB, -15, 0);
      canvas.drawLine(wBStart, wBEnd, dimPaint);
      _drawDimensionText(canvas, '${(widthB - depthA).toInt()} cm', 
          project((depthA + widthB) / 2, -20, 0));
    }
    
    if (shelfCount > 1) {
      final gapHeight = space;
      final zStart = thick;
      final zEnd = zStart + gapHeight;
      
      final dimX = 0.0;
      final dimY = widthA + 10.0;
      
      final pBot = project(dimX, dimY, zStart);
      final pTop = project(dimX, dimY, zEnd);
      
      canvas.drawLine(pBot, pTop, dimPaint);
      
      final tickSize = 3.0;
      canvas.drawLine(
        project(dimX - tickSize, dimY, zStart),
        project(dimX + tickSize, dimY, zStart),
        dimPaint
      );
      canvas.drawLine(
        project(dimX - tickSize, dimY, zEnd),
        project(dimX + tickSize, dimY, zEnd),
        dimPaint
      );
      
      final gapCm = gapHeight.toStringAsFixed(1);
      final textSpan = TextSpan(
        text: '$gapCm cm',
        style: const TextStyle(
          color: AppColors.textSecondary, 
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      );
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      
      final midPoint = project(dimX, dimY, (zStart + zEnd) / 2);
      final textPos = midPoint - Offset(textPainter.width + 4, textPainter.height / 2);
      
      textPainter.paint(canvas, textPos);
    }
    
    canvas.restore();
  }
  
  void _drawBox(
      Canvas canvas, 
      Offset Function(double, double, double) project,
      double x, double y, double z,
      double dx, double dy, double dz,
      Paint top, Paint side, Paint front, Paint outline) {
      
      final p0 = project(x, y, z + dz);
      final p1 = project(x + dx, y, z + dz);
      final p2 = project(x + dx, y + dy, z + dz);
      final p3 = project(x, y + dy, z + dz);
      
      final pathTop = Path()..moveTo(p0.dx, p0.dy)..lineTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy)..lineTo(p3.dx, p3.dy)..close();
      canvas.drawPath(pathTop, top);
      canvas.drawPath(pathTop, outline);
      
      final p0_b = project(x, y, z);
      final p1_b = project(x + dx, y, z);
      final p2_b = project(x + dx, y + dy, z);
      final p3_b = project(x, y + dy, z);

      final pathFrontLeft = Path()
        ..moveTo(p3.dx, p3.dy)
        ..lineTo(p2.dx, p2.dy)
        ..lineTo(p2_b.dx, p2_b.dy)
        ..lineTo(p3_b.dx, p3_b.dy)
        ..close();
      canvas.drawPath(pathFrontLeft, front);
      canvas.drawPath(pathFrontLeft, outline);

      final pathSide = Path()
        ..moveTo(p1.dx, p1.dy)
        ..lineTo(p2.dx, p2.dy)
        ..lineTo(p2_b.dx, p2_b.dy)
        ..lineTo(p1_b.dx, p1_b.dy)
        ..close();
        
      canvas.drawPath(pathSide, side);
      canvas.drawPath(pathSide, outline);
  }

  void _drawDimensionText(Canvas canvas, String text, Offset position, {bool isVertical = false}) {
    final textSpan = TextSpan(
      text: text,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 8,
        fontWeight: FontWeight.bold,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    
    canvas.save();
    canvas.translate(position.dx, position.dy);
    if (isVertical) {
      canvas.rotate(-1.5708);
    }
    textPainter.paint(canvas, Offset(-textPainter.width / 2, -textPainter.height / 2));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant IsometricCornerShelfPainter oldDelegate) {
    return oldDelegate.height != height ||
           oldDelegate.widthA != widthA ||
           oldDelegate.depthA != depthA ||
           oldDelegate.widthB != widthB ||
           oldDelegate.depthB != depthB ||
           oldDelegate.shelfCount != shelfCount ||
           oldDelegate.isXRay != isXRay;
  }
}
