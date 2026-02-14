
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:woodcut/presentation/theme/app_theme.dart';
import 'package:woodcut/presentation/screens/input_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  group('Theme Tests', () {
    test('AppColors verify constants', () {
      expect(AppColors.primary, isA<Color>());
      expect(AppColors.background, isA<Color>());
      expect(AppColors.orange, AppColors.primary); // Verify alias
    });

    test('AppColors static const verify', () {
       // Bu test derleme zamanında sabit olup olmadığını kontrol eder (derlenirse geçer)
       const color = AppColors.orange;
       expect(color, isNotNull);
    });
  });

  group('Widget Compilation Tests', () {
     testWidgets('InputScreen builds without syntax errors', (WidgetTester tester) async {
       await tester.pumpWidget(
         const ProviderScope(
           child: MaterialApp(
             home: InputScreen(),
           ),
         ),
       );
       expect(find.byType(InputScreen), findsOneWidget);
     });
  });
}
