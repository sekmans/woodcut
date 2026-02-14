import 'package:flutter/material.dart';
import '../../domain/models/plate_layout.dart';
import '../../domain/models/placed_piece.dart';
import '../../domain/models/rectangle.dart';
import '../../domain/enums/part_type.dart';
import '../theme/app_theme.dart';

/// Kesim diyagramı painter - Cyber Dark Theme
class CuttingDiagramPainter extends CustomPainter {
  final PlateLayout plateLayout;
  final double plateWidth;
  final double plateHeight;
  final bool rotateView;

  CuttingDiagramPainter({
    required this.plateLayout,
    required this.plateWidth,
    required this.plateHeight,
    this.rotateView = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Rotate view aktifse boyutları yer değiştir
    final effectivePlateWidth = rotateView ? plateHeight : plateWidth;
    final effectivePlateHeight = rotateView ? plateWidth : plateHeight;

    // Ölçeklendirme faktörü
    final scaleX = size.width / effectivePlateWidth;
    final scaleY = size.height / effectivePlateHeight;
    final scale = scaleX < scaleY ? scaleX : scaleY;

    // Ortalama için offset
    final scaledWidth = effectivePlateWidth * scale;
    final scaledHeight = effectivePlateHeight * scale;
    final offsetX = (size.width - scaledWidth) / 2;
    final offsetY = (size.height - scaledHeight) / 2;

    // Plaka arka planı (Koyu)
    final platePaint = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.fill;

    final plateRect = Rect.fromLTWH(offsetX, offsetY, scaledWidth, scaledHeight);
    canvas.drawRect(plateRect, platePaint);

    // Plaka kenarlığı (Neon Yeşil)
    final borderPaint = Paint()
      ..color = AppColors.primary.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawRect(plateRect, borderPaint);

    // Parçaları çiz
    for (final piece in plateLayout.placedPieces) {
      _drawPiece(canvas, piece, scale, offsetX, offsetY);
    }

    // Firez (yeniden kullanılabilir) alanları çiz (Hatched Pattern)
    for (final rect in plateLayout.firezRectangles) {
      _drawFirez(canvas, rect, scale, offsetX, offsetY);
    }

    // Plaka ölçüsü
    _drawPlateLabel(canvas, size, offsetX, offsetY, scaledWidth, scaledHeight);
  }

  void _drawPiece(
    Canvas canvas,
    PlacedPiece piece,
    double scale,
    double offsetX,
    double offsetY,
  ) {
    double x, y, w, h;
    
    if (rotateView) {
      x = piece.y * scale + offsetX;
      y = piece.x * scale + offsetY;
      w = piece.height * scale;
      h = piece.width * scale;
    } else {
      x = piece.x * scale + offsetX;
      y = piece.y * scale + offsetY;
      w = piece.width * scale;
      h = piece.height * scale;
    }

    // Parça rengi (Koyu dolgu)
    final color = _getColorForType(piece.partType);

    // Dolgu (Koyu)
    final fillPaint = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.fill;

    final rect = Rect.fromLTWH(x, y, w, h);
    canvas.drawRect(rect, fillPaint);

    // Kenarlık (Neon Yeşil)
    final strokePaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawRect(rect, strokePaint);

    // İç dolgu gradient efekti
    final innerPaint = Paint()
      ..color = color.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    
    final innerRect = Rect.fromLTWH(x + 2, y + 2, w - 4, h - 4);
    if (innerRect.width > 0 && innerRect.height > 0) {
      canvas.drawRect(innerRect, innerPaint);
    }

    // Ölçü metni - HER ZAMAN göster
    final dimText = '${piece.width.toInt()}×${piece.height.toInt()}';
    // Dinamik font boyutu: Parça boyutuna göre ayarla ama minimum okunabilir boyutta tut
    double fontSize = 12.0; // Base font increased
    if (w < 60 || h < 40) fontSize = 10.0;
    if (w < 40 || h < 30) fontSize = 8.0;
    if (w > 120 && h > 80) fontSize = 14.0;
    
    // Zoom yapıldığında net görünmesi için text scale factor'u hesaba katmıyoruz
    // çünkü canvas zaten scale edilmiş durumda.

    _drawSmartText(canvas, dimText, rect, scale);

    // Tip kısaltması - HER ZAMAN göster (Eğer yer varsa)
    // Sadece biraz büyük parçalarda göster
    if (w > 40 && h > 30) {
      final typeText = piece.partType.shortName;
      _drawText(canvas, typeText, x + w / 2, y + h / 2 + 8, 10, isBold: true, color: AppColors.primary);
    }
  }

  void _drawSmartText(Canvas canvas, String text, Rect rect, double scale) {
    // 1. Önce sığıp sığmadığına bak
    // Minimum okunabilir boyut (ekran pikseli cinsinden). 
    // Scale ile çarpılmış rect boyutlarına bakıyoruz.
    
    // NOT: rect zaten scale edilmiş koordinatlara sahip (paint metodunda hesaplandı)
    // w = piece.width * scale, h = piece.height * scale
    
    final width = rect.width;
    final height = rect.height;

    // Çok küçükse hiç çizme
    if (width < 25 && height < 25) return;

    bool rotate = false;
    double fontSize = 12.0;
    
    // Dikey parça ise ve yatay sığmıyorsa döndür
    if (height > width * 1.5) {
      rotate = true;
    }

    // Boyuta göre font size ayarla
    final minDim = rotate ? width : height;
    final longDim = rotate ? height : width;

    if (minDim < 30) fontSize = 9.0;
    if (minDim < 20) fontSize = 8.0;
    
    // Uzunluk kontrolü
    // Tahmini text uzunluğu (karakter sayısı * yaklaşık piksel)
    final textLen = text.length * (fontSize * 0.6); 
    
    // Eğer sığmıyorsa fontu küçült
    if (textLen > longDim) {
       fontSize = fontSize * (longDim / textLen) * 0.9;
    }
    
    // Okunmayacak kadar küçükse çizme
    if (fontSize < 6.0) return;

    _drawText(
      canvas, 
      text, 
      rect.center.dx, 
      rect.center.dy, 
      fontSize, 
      isRotated: rotate
    );


  }

  Color _getColorForType(PartType type) {
    switch (type) {
      case PartType.sideLeft:
      case PartType.sideRight:
        return AppColors.sidePanel;
      case PartType.top:
      case PartType.bottom:
        return AppColors.topBottomPanel;
      case PartType.shelf:
        return AppColors.shelfPanel;
      case PartType.leg:
        return const Color(0xFF4d6a47);
      case PartType.skirt:
        return const Color(0xFF3d5c38);
      case PartType.tableTop:
        return AppColors.primary;
      case PartType.sidePanel:
        return AppColors.sidePanel;
      case PartType.backPanel:
        return const Color(0xFF1a2a17);
      case PartType.door:
        return AppColors.primary.withOpacity(0.8);
      case PartType.other:
        return const Color(0xFF2d4428);
    }
  }

  void _drawFirez(
    Canvas canvas,
    Rectangle firez,
    double scale,
    double offsetX,
    double offsetY,
  ) {
    double x, y, w, h;

    if (rotateView) {
      x = firez.y * scale + offsetX;
      y = firez.x * scale + offsetY;
      w = firez.height * scale;
      h = firez.width * scale;
    } else {
      x = firez.x * scale + offsetX;
      y = firez.y * scale + offsetY;
      w = firez.width * scale;
      h = firez.height * scale;
    }

    final rect = Rect.fromLTWH(x, y, w, h);

    // Arka plan (Çok koyu)
    final bgPaint = Paint()
      ..color = const Color(0xFF1a1a1a)
      ..style = PaintingStyle.fill;
    canvas.drawRect(rect, bgPaint);

    // Hatched (Çapraz Çizgili) Desen - Safety Orange
    _drawHatchedPattern(canvas, rect, AppColors.safetyOrange);

    // Kenarlık (Safety Orange kesikli)
    final strokePaint = Paint()
      ..color = AppColors.safetyOrange.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    _drawDashedRect(canvas, rect, strokePaint);

    // Ölçü metni
    final text = '${firez.width.toInt()}×${firez.height.toInt()}';
    final fontSize = w > 80 && h > 50 ? 11.0 : 9.0;
    _drawText(canvas, text, x + w / 2, y + h / 2, fontSize, color: AppColors.safetyOrange);
  }

  void _drawHatchedPattern(Canvas canvas, Rect rect, Color color) {
    final paint = Paint()
      ..color = color.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.save();
    canvas.clipRect(rect);

    final spacing = 8.0;
    final diagonal = rect.width + rect.height;

    // Çapraz çizgiler (Sol üstten sağ alta)
    for (double i = -diagonal; i < diagonal; i += spacing) {
      canvas.drawLine(
        Offset(rect.left + i, rect.top),
        Offset(rect.left + i + rect.height, rect.bottom),
        paint,
      );
    }

    canvas.restore();
  }

  void _drawDashedRect(Canvas canvas, Rect rect, Paint paint) {
    const dashWidth = 5.0;
    const dashSpace = 3.0;
    final path = Path();

    // Top
    for (double i = rect.left; i < rect.right; i += dashWidth + dashSpace) {
      path.moveTo(i, rect.top);
      path.lineTo((i + dashWidth).clamp(rect.left, rect.right), rect.top);
    }
    // Right
    for (double i = rect.top; i < rect.bottom; i += dashWidth + dashSpace) {
      path.moveTo(rect.right, i);
      path.lineTo(rect.right, (i + dashWidth).clamp(rect.top, rect.bottom));
    }
    // Bottom
    for (double i = rect.left; i < rect.right; i += dashWidth + dashSpace) {
      path.moveTo(i, rect.bottom);
      path.lineTo((i + dashWidth).clamp(rect.left, rect.right), rect.bottom);
    }
    // Left
    for (double i = rect.top; i < rect.bottom; i += dashWidth + dashSpace) {
      path.moveTo(rect.left, i);
      path.lineTo(rect.left, (i + dashWidth).clamp(rect.top, rect.bottom));
    }

    canvas.drawPath(path, paint);
  }

  void _drawText(
    Canvas canvas,
    String text,
    double centerX,
    double centerY,
    double fontSize, {
    bool isBold = false,
    bool isRotated = false,
    Color color = AppColors.textPrimary,
  }) {
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
      ),
    );

    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    final offset = Offset(
      centerX - (isRotated ? textPainter.height : textPainter.width) / 2,
      centerY - (isRotated ? textPainter.width : textPainter.height) / 2,
    );
    
    if (isRotated) {
      canvas.save();
      canvas.translate(centerX, centerY);
      canvas.rotate(-1.5708); // -90 degrees
      canvas.translate(-centerX, -centerY);
      
      // Rotate edince width/height yer değiştirir, o yüzden centerlamayı tekrar düşünmek lazım
      // Aslında translate edip 0,0'a çizmek daha kolay
      final centeredOffset = Offset(-textPainter.width / 2, -textPainter.height / 2);
      textPainter.paint(canvas, centeredOffset);
      
      canvas.restore();
    } else {
      final offset = Offset(
        centerX - textPainter.width / 2,
        centerY - textPainter.height / 2,
      );
      textPainter.paint(canvas, offset);
    }
  }

  void _drawPlateLabel(
    Canvas canvas,
    Size size,
    double offsetX,
    double offsetY,
    double scaledWidth,
    double scaledHeight,
  ) {
    final text = '${plateWidth.toInt()} × ${plateHeight.toInt()} mm';
    
    final textSpan = TextSpan(
      text: text,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 12,
      ),
    );

    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    final offset = Offset(
      offsetX + scaledWidth - textPainter.width - 8,
      offsetY + scaledHeight + 8,
    );

    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CuttingDiagramPainter oldDelegate) {
    return oldDelegate.plateLayout != plateLayout || oldDelegate.rotateView != rotateView;
  }
}

/// Kesim diyagramı widget'ı
class CuttingDiagramWidget extends StatefulWidget {
  final PlateLayout plateLayout;
  final double plateWidth;
  final double plateHeight;
  final int plateIndex;
  final int totalPlates;

  const CuttingDiagramWidget({
    super.key,
    required this.plateLayout,
    required this.plateWidth,
    required this.plateHeight,
    required this.plateIndex,
    required this.totalPlates,
  });

  @override
  State<CuttingDiagramWidget> createState() => _CuttingDiagramWidgetState();
}

class _CuttingDiagramWidgetState extends State<CuttingDiagramWidget> {
  bool _rotateView = true; // Default to landscape view

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: Column(
        children: [
          // Plaka başlığı ve Kontroller
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Sol taraf boşluk (dengelmesi için)
                const SizedBox(width: 40),
                
                // Başlık
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.grid_on, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Plaka ${widget.plateIndex + 1} / ${widget.totalPlates}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),

                // Döndürme butonu
                IconButton(
                  icon: Icon(
                    _rotateView ? Icons.crop_landscape : Icons.crop_portrait,
                    color: AppColors.secondary,
                  ),
                  tooltip: 'Görünümü Döndür',
                  onPressed: () {
                    setState(() {
                      _rotateView = !_rotateView;
                    });
                  },
                ),
              ],
            ),
          ),
          
          // Diyagram
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return InteractiveViewer(
                    maxScale: 5.0,
                    minScale: 1.0,
                    boundaryMargin: const EdgeInsets.all(20),
                    child: CustomPaint(
                      size: Size(constraints.maxWidth, constraints.maxHeight - 30),
                      painter: CuttingDiagramPainter(
                        plateLayout: widget.plateLayout,
                        plateWidth: widget.plateWidth,
                        plateHeight: widget.plateHeight,
                        rotateView: _rotateView,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Parça sayısı ve Legend
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${widget.plateLayout.pieceCount} parça',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 24),
                // Legend - Fire
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: AppColors.safetyOrange.withOpacity(0.3),
                        border: Border.all(color: AppColors.safetyOrange),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Fire',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Color extension
extension _ColorExtension on Color {
  Color darken(double amount) {
    final hsl = HSLColor.fromColor(this);
    final darkened = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return darkened.toColor();
  }
}
