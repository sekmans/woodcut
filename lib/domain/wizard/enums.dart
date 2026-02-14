import 'package:flutter/material.dart';

enum DeskUserType {
  gamer(height: 75, depth: 70, needsCableManagement: true, icon: Icons.sports_esports),
  student(height: 73, depth: 60, needsDrawers: true, icon: Icons.school),
  child(height: 65, depth: 55, adjustableHeight: true, icon: Icons.child_care),
  office(height: 72, depth: 60, needsKeyboardTray: false, icon: Icons.work);
  
  final int height; // cm
  final int depth;
  final bool needsCableManagement;
  final bool needsDrawers;
  final bool adjustableHeight;
  final bool needsKeyboardTray;
  final IconData icon;

  const DeskUserType({
    required this.height,
    required this.depth,
    required this.icon,
    this.needsCableManagement = false,
    this.needsDrawers = false,
    this.adjustableHeight = false,
    this.needsKeyboardTray = false,
  });

  String displayName(BuildContext context) {
    switch (this) {
      case DeskUserType.gamer: return 'Oyuncu';
      case DeskUserType.student: return 'Öğrenci';
      case DeskUserType.child: return 'Çocuk';
      case DeskUserType.office: return 'Ofis';
    }
  }

  String description(BuildContext context) {
    switch (this) {
      case DeskUserType.gamer: return 'Geniş alan, kasa bölmesi ve kablo yönetimi';
      case DeskUserType.student: return 'Çekmeceli ve kitap düzenine uygun';
      case DeskUserType.child: return 'Ergonomik ve alçak yükseklik';
      case DeskUserType.office: return 'Sade ve verimli çalışma alanı';
    }
  }
}

enum DeskLayout {
  straight(minWidth: 80, maxWidth: 200, label: 'Düz Masa'),
  lShape(minWidth: 100, requiresCornerSupport: true, label: 'L Tipi Masa');

  final int minWidth;
  final int? maxWidth;
  final bool requiresCornerSupport;
  final String label;

  const DeskLayout({
    required this.minWidth, 
    this.maxWidth, 
    this.requiresCornerSupport = false,
    required this.label,
  });

  String displayName(BuildContext context) => label;
}

enum MaterialTier {
  economy(priceMultiplier: 1.0, maxSpan: 120, name: 'Suntalam'), // Suntalam
  standard(priceMultiplier: 1.5, maxSpan: 140, name: 'MDF Lam'), // MDF
  premium(priceMultiplier: 2.2, maxSpan: 180, name: 'Masif Panel'); // Masif

  final double priceMultiplier;
  final int maxSpan;
  final String name;

  const MaterialTier({
    required this.priceMultiplier, 
    required this.maxSpan,
    required this.name,
  });

  String displayName(BuildContext context) => name;
}
