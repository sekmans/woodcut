import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:woodcut/presentation/widgets/classic_shelf_painter.dart';

void main() {
  test('ClassicShelfPainter renders without error', () {
    final painter = ClassicShelfPainter(
      width: 60,
      height: 100,
      depth: 30,
      thickness: 1.8,
      shelfCount: 3,
    );

    // Should paint without error
    expect(
      () => painter.paint(TestCanvas(), Size(500, 500)), 
      returnsNormally
    );
  });
  
  test('ClassicShelfPainter handles large shelf count', () {
    final painter = ClassicShelfPainter(
      width: 60,
      height: 100,
      depth: 30,
      thickness: 1.8,
      shelfCount: 20, // Stress test
    );
    expect(() => painter.paint(TestCanvas(), Size(500, 500)), returnsNormally);
  });
}

class TestCanvas implements Canvas {
  @override
  void save() {}
  
  @override
  void restore() {}
  
  @override
  void translate(double dx, double dy) {}
  
  @override
  void scale(double sx, [double? sy]) {}
  
  @override
  void rotate(double radians) {}
  
  @override
  void drawPath(Path path, Paint paint) {}
  
  @override
  void drawRect(Rect rect, Paint paint) {}
  
  @override
  void drawLine(Offset p1, Offset p2, Paint paint) {}
  
  @override
  void drawCircle(Offset c, double radius, Paint paint) {}
  
  @override
  void drawColor(Color color, BlendMode blendMode) {}

  // Removed unused overrides to simplify mock

  @override
  void drawParagraph(Paragraph paragraph, Offset offset) {}

  
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
