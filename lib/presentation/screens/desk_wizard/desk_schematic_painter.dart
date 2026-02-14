import 'package:flutter/material.dart';
import '../../../domain/wizard/desk_wizard_state.dart';
import '../../../domain/wizard/enums.dart';

class DeskSchematicPainter extends CustomPainter {
  final Dimensions dimensions;
  final DeskUserType userType;
  final DeskLayout layout;

  // Sabit değerler
  static const double _scale = 1.0; // 1cm = 1px (ekrana sığdırmak için)
  static const double _padding = 40.0;

  DeskSchematicPainter({
    required this.dimensions,
    required this.userType,
    required this.layout,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Ölçekleme faktörü hesapla
    final maxDim = dimensions.width > dimensions.depth ? dimensions.width : dimensions.depth;
    final scaleFactor = (size.width - _padding * 2) / maxDim;

    final paint = Paint()
      ..color = Colors.brown.shade300
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.brown.shade800
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Ana tabla çizimi
    final deskRect = Rect.fromLTWH(
      (size.width - dimensions.width * scaleFactor) / 2, // Yatay ortala
      (size.height - dimensions.depth * scaleFactor) / 2, // Dikey ortala
      dimensions.width * scaleFactor,
      dimensions.depth * scaleFactor,
    );
    canvas.drawRect(deskRect, paint);
    canvas.drawRect(deskRect, borderPaint);

    // L Şekli Çizimi
    if (layout == DeskLayout.lShape) {
       // Basit bir L eklentisi
       final lWidth = 100.0 * scaleFactor;
       final lDepth = dimensions.depth * scaleFactor;
       final lRect = Rect.fromLTWH(
         deskRect.left, 
         deskRect.bottom, 
         lDepth, // Derinlik kadar genişlik (dönüş)
         lWidth, // Uzunluk
       );
       canvas.drawRect(lRect, paint);
       canvas.drawRect(lRect, borderPaint);
    }

    // Kullanıcı tipine özel detaylar
    if (userType == DeskUserType.gamer) {
      _drawCaseShelf(canvas, deskRect, scaleFactor);
      _drawCableManagement(canvas, deskRect, scaleFactor);
    }

    // Ölçü çizgileri
    _drawDimensionLines(canvas, deskRect);
  }

  void _drawCaseShelf(Canvas canvas, Rect deskRect, double scale) {
    final shelfPaint = Paint()
      ..color = Colors.grey.shade600
      ..style = PaintingStyle.fill;

    final shelfRect = Rect.fromLTWH(
      deskRect.right - (30 * scale), // Biraz içeride
      deskRect.top + (5 * scale),
      25 * scale,
      40 * scale,
    );
    
    // Üstten görünüşte kasa rafı masanın altında kalır, dotted line ile gösterilebilir
    // Ancak basitlik için üstüne çiziyoruz.
    canvas.drawRect(shelfRect, shelfPaint);

    // "Kasa" etiketi
    final textPainter = TextPainter(
      text: const TextSpan(
        text: 'Kasa',
        style: TextStyle(color: Colors.white, fontSize: 10),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    
    textPainter.paint(
      canvas,
      Offset(shelfRect.center.dx - textPainter.width / 2, shelfRect.center.dy - textPainter.height / 2),
    );
  }

  void _drawCableManagement(Canvas canvas, Rect deskRect, double scale) {
      // Masa arkasında ince bir şerit
      final cablePaint = Paint()
        ..color = Colors.black26
        ..style = PaintingStyle.fill;
      
      final trayRect = Rect.fromLTWH(
        deskRect.left + (10 * scale),
        deskRect.top, // Arka kısım (top)
        deskRect.width - (20 * scale),
        5 * scale,
      );
      canvas.drawRect(trayRect, cablePaint);
  }

  void _drawDimensionLines(Canvas canvas, Rect rect) {
    final dimPaint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 1;

    // Genişlik ölçü çizgisi
    canvas.drawLine(
      Offset(rect.left, rect.bottom + 10),
      Offset(rect.right, rect.bottom + 10),
      dimPaint,
    );

    // Ölçü metni
    final widthText = TextPainter(
      text: TextSpan(
        text: '${dimensions.width} cm',
        style: const TextStyle(color: Colors.blue, fontSize: 12, fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    widthText.paint(
      canvas,
      Offset(rect.center.dx - widthText.width / 2, rect.bottom + 12),
    );
  }

  @override
  bool shouldRepaint(DeskSchematicPainter oldDelegate) {
    return oldDelegate.dimensions != dimensions ||
           oldDelegate.userType != userType ||
           oldDelegate.layout != layout;
  }
}
