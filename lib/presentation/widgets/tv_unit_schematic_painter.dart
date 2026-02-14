import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../../domain/enums/tv_unit_style.dart';

class TvUnitSchematicPainter extends CustomPainter {
  final double width;
  final double height;
  final double depth;
  final TvUnitStyle style;
  final bool hasDrawers;
  final bool hasDoors;
  final int doorCount;
  final bool isXRay;

  TvUnitSchematicPainter({
    required this.width,
    required this.height,
    required this.depth,
    required this.style,
    required this.hasDrawers,
    required this.hasDoors,
    required this.doorCount,
    this.isXRay = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Isometric Scaling
    final isoW = (width + depth) * 1.5;
    final isoH = (width + depth) * 0.5 + height;
    
    final scaleX = (size.width - 60) / isoW;
    final scaleY = (size.height - 60) / isoH;
    
    double scale = scaleX < scaleY ? scaleX : scaleY;
    if (scale < 0.5) scale = 0.5;
    if (scale > 3.0) scale = 3.0;
    
    Offset iso(double x, double y, double z) {
      final px = (x - y) * 0.866; 
      final py = (x + y) * 0.5 - z; 
      // Offset cy with a bit of vertical centering adjustment
      return Offset(cx + px * scale, cy + py * scale + (height * scale * 0.2));
    }

    final paintStroke = Paint()
      ..style = PaintingStyle.stroke
      ..color = AppColors.primary.withOpacity(0.8)
      ..strokeWidth = 1.2;

    final bodyColor = const Color(0xFF1e2b1b); // Industrial Surface
    final bodyPaint = Paint()..color = isXRay ? bodyColor.withOpacity(0.3) : bodyColor..style = PaintingStyle.fill;
    
    final tw = width / 2;
    final td = depth / 2;
    final legH = style.hasLegs ? 15.0 : 0.0;
    final unitH = height - legH;

    // 1. Ayaklar (Stile göre)
    if (style.hasLegs) {
      final legPaint = Paint()..color = const Color(0xFF2d4428)..style = PaintingStyle.fill;
      double legW = 4.0;
      double legD = 4.0;
      
      // Retro ise biraz daha geniş ve farklı renk yapabiliriz
      if (style == TvUnitStyle.retro) {
        legW = 6.0;
        legD = 6.0;
      }

      _drawBox(canvas, iso, x: -tw + 2, y: td - legD - 2, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke, isXRay: isXRay);
      _drawBox(canvas, iso, x: tw - legW - 2, y: td - legD - 2, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke, isXRay: isXRay);
      _drawBox(canvas, iso, x: tw - legW - 2, y: -td + 2, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke, isXRay: isXRay);
      _drawBox(canvas, iso, x: -tw + 2, y: -td + 2, z: 0, w: legW, d: legD, h: legH, fill: legPaint, stroke: paintStroke, isXRay: isXRay);
    } else if (style == TvUnitStyle.floating) {
      // Gölge/Derinlik efekti (Opsiyonel)
    }

    // 2. Ana Gövde (Main Body cabinet)
    _drawBox(canvas, iso, x: -tw, y: -td, z: legH, w: width, d: depth, h: unitH, fill: bodyPaint, stroke: paintStroke, isXRay: isXRay);

    // 3. Kapaklar ve Çekmeceler (Front Face)
    if (!isXRay && (hasDoors || hasDrawers)) {
      final accentPaint = Paint()..color = AppColors.primary.withOpacity(0.15)..style = PaintingStyle.fill;
      final doorCountToDraw = doorCount > 0 ? doorCount : 1;
      final sectionW = width / doorCountToDraw;
      
      for (int i = 0; i < doorCountToDraw; i++) {
        final startX = -tw + (i * sectionW);
        // Kapak/Çekmece çizgisi (ön yüzeyde y+d konumunda)
        final p1 = iso(startX + 1, td, legH + 1);
        final p2 = iso(startX + sectionW - 1, td, legH + 1);
        final p3 = iso(startX + sectionW - 1, td, legH + unitH - 1);
        final p4 = iso(startX + 1, td, legH + unitH - 1);
        
        final path = Path()..moveTo(p1.dx, p1.dy)..lineTo(p2.dx, p2.dy)..lineTo(p3.dx, p3.dy)..lineTo(p4.dx, p4.dy)..close();
        canvas.drawPath(path, accentPaint);
        canvas.drawPath(path, paintStroke);
        
        // Kulp simülasyonu
        final handleP = iso(startX + sectionW / 2, td, legH + unitH * 0.7);
        canvas.drawCircle(handleP, 2 * scale, Paint()..color = AppColors.primary);
      }
    }

    // 4. Malzeme dokusu (Masif Panel simülasyonu)
    if (!isXRay) {
      final grainPaint = Paint()..color = AppColors.primary.withOpacity(0.05)..strokeWidth = 1;
      double pW = 10.0; // cm simülasyonu
      int count = (width / pW).ceil();
      for (int i = 1; i < count; i++) {
        double curX = -tw + (i * pW);
        if (curX >= tw) break;
        Offset top1 = iso(curX, -td, legH + unitH);
        Offset top2 = iso(curX, td, legH + unitH);
        canvas.drawLine(top1, top2, grainPaint);
      }
    }
  }

  void _drawBox(Canvas canvas, Offset Function(double, double, double) iso, {
    required double x, required double y, required double z,
    required double w, required double d, required double h,
    required Paint fill, required Paint stroke,
    required bool isXRay,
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
      canvas.drawPath(path, Paint()..color = Colors.black.withOpacity(0.1));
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
      canvas.drawPath(path, Paint()..color = Colors.black.withOpacity(0.2));
    }
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(covariant TvUnitSchematicPainter oldDelegate) {
    return oldDelegate.width != width || 
           oldDelegate.height != height || 
           oldDelegate.depth != depth || 
           oldDelegate.style != style ||
           oldDelegate.hasDrawers != hasDrawers ||
           oldDelegate.hasDoors != hasDoors ||
           oldDelegate.doorCount != doorCount ||
           oldDelegate.isXRay != isXRay;
  }
}
