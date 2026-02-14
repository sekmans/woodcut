import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ClassicShelfPainter extends CustomPainter {
  final double width;
  final double height;
  final double depth; // Not visualized in 2D Front View but kept for API compatibility
  final double thickness;
  final int shelfCount;
  final bool isXRay; // Not strictly needed for open shelves but kept
  final double? shelfSpacing; // Optional fixed spacing in cm

  ClassicShelfPainter({
    required this.width,
    required this.height,
    required this.depth,
    this.thickness = 1.8,
    required this.shelfCount,
    this.isXRay = false,
    this.shelfSpacing,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    // Isometric Projection
    // x, y, z are in logical units (CM typically)
    Offset project(double x, double y, double z) {
      // Standard isometric Angles: 30 degrees
      // x axis -> 30 deg to right
      // y axis -> 30 deg to left (represents depth)
      // z axis -> vertical up
      
      // Let's use a standard implementation:
      // x goes right-down, y goes left-down? 
      // Common Iso: 
      // X = (x - y) * cos(30)
      // Y = (x + y) * sin(30) - z
      
      final double angle = 30 * 3.14159 / 180;
      final double cos30 = 0.866;
      final double sin30 = 0.5;

      // x (width) axis: angle 330 (-30) or 30?
      // let's say width is to the right.
      // depth is to the left.
      
      final double isoX = (x - height * 0) * cos30 + (y * -cos30); // Rotate 30
      // This is getting complicated to derive. Let's use the simpler one I had before.
      
      final double ix = (x - y) * 0.866;
      final double iy = (x + y) * 0.5 - z;
      
      return Offset(ix, iy);
    }

    // Determine content bounds for auto-scaling
    final points = [
      project(0, 0, 0),
      project(width, 0, 0),
      project(0, depth, 0),
      project(width, depth, 0),
      project(0, 0, height),
      project(width, 0, height),
      project(0, depth, height),
      project(width, depth, height),
      // Padding triggers for labels (extend bounds)
      project(-25, 0, height/2), // Left label padding
      project(width + 25, depth/2, 0), // Right/Bottom label padding
      project(width/2, -15, 0), // Bottom label padding
      project(width/2, depth + 15, 0), // Top/Back visual padding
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
    
    final padding = 60.0; // Increased padding to match CornerShelves
    final scaleX = (size.width - padding) / contentW;
    final scaleY = (size.height - padding) / contentH;
    final scale = scaleX < scaleY ? scaleX : scaleY;

    final scaledCenterX = (minX + maxX) / 2;
    final scaledCenterY = (minY + maxY) / 2;
    
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    canvas.translate(-scaledCenterX, -scaledCenterY);

    // --- Paints ---
    final topFaceColor = Paint()..color = (isXRay ? AppColors.primary.withOpacity(0.2) : const Color(0xFFD7CCC8))..style = PaintingStyle.fill;
    final sideFaceColor = Paint()..color = (isXRay ? AppColors.primary.withOpacity(0.15) : const Color(0xFFBCAAA4))..style = PaintingStyle.fill;
    final frontFaceColor = Paint()..color = (isXRay ? AppColors.primary.withOpacity(0.1) : const Color(0xFFA1887F))..style = PaintingStyle.fill;
    
    final outlinePaint = Paint()
      ..color = AppColors.primary.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0 / scale
      ..strokeCap = StrokeCap.round;

    void drawFace(List<Offset> vertices, Paint fill, Paint border) {
      final path = Path()..moveTo(vertices[0].dx, vertices[0].dy);
      for (int i = 1; i < vertices.length; i++) {
        path.lineTo(vertices[i].dx, vertices[i].dy);
      }
      path.close();
      canvas.drawPath(path, fill);
      canvas.drawPath(path, border);
    }

    void drawCuboid(double x, double y, double z, double w, double d, double h,
        {bool showTop = true, bool showFront = true, bool showRight = true, bool showLeft = true}) {
      
      final p000 = project(x, y, z);
      final p100 = project(x+w, y, z);
      final p110 = project(x+w, y+d, z);
      final p010 = project(x, y+d, z);
      
      final p001 = project(x, y, z+h);
      final p101 = project(x+w, y, z+h);
      final p111 = project(x+w, y+d, z+h);
      final p011 = project(x, y+d, z+h);

      // Order: Draw furthest faces first if needed, but here we usually see Top, Front, Side.
      // With this projection (Left-Down Y, Right-Down X, Up Z):
      // Visible faces are usually Top, Front (XZ at Y=0), Left (YZ at X=0).
      
      // Left Face (X=0 plane relative to cuboid)
       if (showLeft) {
        drawFace([p001, p011, p010, p000], sideFaceColor, outlinePaint);
      }
      
      // Right Face (X=W plane) - Only visible if we look from right? 
      // In standard projection isoX = (x-y), 
      // If x increases, isoX increases. 
      // We see the Left face (Start of X) if we are effectively to the left of the object center?
      // Actually, usually we see Top, Front (Ymin), Right (Xmax)?
      // Let's rely on standard "Corner" look.
      // We draw Left Panel at X=0. We see its Front and Top and ... Right side (inner)?
      
      if (showRight) {
        drawFace([p101, p111, p110, p100], sideFaceColor, outlinePaint);
      }

      // Front Face (Y=0 plane)
      if (showFront) {
        drawFace([p001, p101, p100, p000], frontFaceColor, outlinePaint);
      }

      // Top Face
      if (showTop) {
        drawFace([p001, p101, p111, p011], topFaceColor, outlinePaint);
      }
    }
    
    // Draw Parts
    final t = thickness; // in cm
    
    // 1. Left Side Panel
    // Visible: Top, Front, Right (Inner), Left (Outer)
    drawCuboid(0, 0, 0, t, depth, height, 
      showRight: true, showLeft: true);
    
    // 2. Internals (Top, Bottom, Shelves)
    // Visible: Top, Front. Sides are hidden by panels.
    // ORDER: Bottom -> Up (Painters Algorithm for Top-Down view)
    
    // Bottom Panel (Lowest Z)
    drawCuboid(t, 0, 0, width - 2*t, depth, t,
      showRight: false, showLeft: false);
    
    // Shelves (Ascending Z)
    if (shelfCount > 0) {
      if (shelfSpacing != null && shelfSpacing! > 0) {
        // Fixed Spacing Logic
        // Z = i * (thickness + spacing)
        // Note: First shelf (i=1) starts after Bottom Panel (t) + Spacing (s).
        // Bottom Panel is thickness t.
        // So Z_1 = t + s.
        
        for (int i = 1; i <= shelfCount; i++) {
           final z = (i * t) + (i * shelfSpacing!);
           // Draw even if it exceeds height? Visual feedback is good.
           // But let's avoid drawing ON TOP of the top panel's face if possible?
           // Just draw.
           drawCuboid(t, 0, z, width - 2*t, depth, t,
              showRight: false, showLeft: false);
        }
      } else {
        // Auto Distribution (Equal Voids)
        final totalFluids = height - ((2 + shelfCount) * t);
        final gap = totalFluids / (shelfCount + 1);
        
        for (int i = 1; i <= shelfCount; i++) {
          final z = t + (gap * i) + (t * (i - 1));
          drawCuboid(t, 0, z, width - 2*t, depth, t,
            showRight: false, showLeft: false);
        }
      }
    }
    
    // Top Panel (Highest Z - Drawn LAST to sit on top)
    drawCuboid(t, 0, height - t, width - 2*t, depth, t,
      showRight: false, showLeft: false);
    
    // 3. Right Side Panel
    // Visible: Top, Front, Left (Inner), Right (Outer)
    drawCuboid(width - t, 0, 0, t, depth, height,
      showRight: true, showLeft: true);
    
    // --- Dimensions ---
    final dimPaint = Paint()
      ..color = AppColors.textSecondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0 / scale;

    void drawDim(Offset p1, Offset p2, String text, {Offset? labelOffset}) {
      canvas.drawLine(p1, p2, dimPaint);
      // Ticks could be added here
      
      // Text
      final ts = TextSpan(text: text, style: TextStyle(color: AppColors.textMain, fontSize: 14/scale, fontWeight: FontWeight.bold));
      final tp = TextPainter(text: ts, textDirection: TextDirection.ltr);
      tp.layout();
      
      final mid = (p1 + p2) / 2;
      canvas.save();
      canvas.translate(mid.dx, mid.dy);
      if (labelOffset != null) canvas.translate(labelOffset.dx/scale, labelOffset.dy/scale);
      
      // Background for text
      final bgRect = Rect.fromCenter(center: Offset.zero, width: tp.width+8/scale, height: tp.height+4/scale);
      canvas.drawRect(bgRect, Paint()..color = const Color(0xFFFFF8E1).withOpacity(0.9)); // Creamy bg matching theme
      
      canvas.translate(-tp.width/2, -tp.height/2);
      tp.paint(canvas, Offset.zero);
      canvas.restore();
    }
    
    // Width Dim (Below)
    // Project at z = -30 for clear separation
    final wP1 = project(0, 0, -30);
    final wP2 = project(width, 0, -30);
    
    // Leader lines
    canvas.drawLine(project(0, 0, 0), wP1, dimPaint..color = dimPaint.color.withOpacity(0.3));
    canvas.drawLine(project(width, 0, 0), wP2, dimPaint);
    
    drawDim(wP1, wP2, '${width.toInt()} cm');
    
    // Height Dim (Left)
    // Project at x = -30
    final hP1 = project(-30, 0, 0);
    final hP2 = project(-30, 0, height);
    
    canvas.drawLine(project(0, 0, 0), hP1, dimPaint);
    canvas.drawLine(project(0, 0, height), hP2, dimPaint);
    
    drawDim(hP1, hP2, '${height.toInt()} cm', labelOffset: Offset(-10, 0));
    
    // Depth Dim (Right)
    // Project at x = width + 30
    final dP1 = project(width + 30, 0, 0);
    final dP2 = project(width + 30, depth, 0);
    
    canvas.drawLine(project(width, 0, 0), dP1, dimPaint);
    canvas.drawLine(project(width, depth, 0), dP2, dimPaint);
    
    drawDim(dP1, dP2, '${depth.toInt()} cm', labelOffset: Offset(10, 5));

    canvas.restore();
  }
  
  // Helper to draw a single face
  void drawFace(List<Offset> vertices, Paint fill, Paint border) {
    // ... moved inside paint to access canvas ... 
    // actually better to have it here but pass canvas
  }

  @override
  bool shouldRepaint(covariant ClassicShelfPainter oldDelegate) {
    return oldDelegate.width != width ||
           oldDelegate.height != height ||
           oldDelegate.thickness != thickness ||
           oldDelegate.shelfCount != shelfCount;
  }
}
