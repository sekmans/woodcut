import 'package:flutter/material.dart';
import '../../domain/models/part.dart';
import '../../domain/enums/part_type.dart';
import '../theme/app_theme.dart';
import 'glass_container.dart';

/// Parça listesi widget'ı - Cyber Dark Theme
class PartListWidget extends StatelessWidget {
  final List<Part> parts;

  const PartListWidget({super.key, required this.parts});

  @override
  Widget build(BuildContext context) {
    if (parts.isEmpty) {
      return Center(
        child: Text(
          'Henüz hesaplama yapılmadı',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    // Parçaları grupla
    final groupedParts = _groupParts(parts);

    return Container(
      color: AppColors.background,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: groupedParts.length,
        itemBuilder: (context, index) {
          final group = groupedParts[index];
          return _PartCard(
            type: group.type,
            width: group.finalWidth,
            height: group.finalHeight,
            quantity: group.quantity,
            isRotated: group.isRotated,
          );
        },
      ),
    );
  }

  /// Aynı tip ve ölçüdeki parçaları grupla
  List<Part> _groupParts(List<Part> parts) {
    final Map<String, Part> grouped = {};
    
    for (final part in parts) {
      // Tip ve ölçüye göre key oluştur
      final key = '${part.type.name}_${part.finalWidth}_${part.finalHeight}';
      
      if (grouped.containsKey(key)) {
        // Mevcut gruba adet ekle
        final existing = grouped[key]!;
        grouped[key] = existing.copyWith(
          quantity: existing.quantity + part.quantity,
        );
      } else {
        grouped[key] = part;
      }
    }
    
    return grouped.values.toList();
  }
}

class _PartCard extends StatelessWidget {
  final PartType type;
  final double width;
  final double height;
  final int quantity;
  final bool isRotated;

  const _PartCard({
    required this.type,
    required this.width,
    required this.height,
    required this.quantity,
    required this.isRotated,
  });

  Color get _color {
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

  String get _typeName {
    switch (type) {
      case PartType.sideLeft:
        return 'Sol Yan Panel';
      case PartType.sideRight:
        return 'Sağ Yan Panel';
      case PartType.top:
        return 'Üst Panel';
      case PartType.bottom:
        return 'Alt Panel';
      case PartType.shelf:
        return 'Ara Raf';
      case PartType.leg:
        return 'Ayak';
      case PartType.skirt:
        return 'Perde';
      case PartType.tableTop:
        return 'Masa Tablası';
      case PartType.sidePanel:
        return 'Yan Panel';
      case PartType.backPanel:
        return 'Arkalık (HDF)';
      case PartType.door:
        return 'Kapak';
      case PartType.other:
        return 'Diğer';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          // Renk göstergesi
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _color, width: 2),
            ),
            child: Center(
              child: Text(
                type.shortName,
                style: TextStyle(
                  color: _color,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          
          // Bilgiler
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _typeName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${width.toInt()} × ${height.toInt()} mm',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                if (isRotated) ...[
                  const SizedBox(height: 2),
                  const Text(
                    '(grain için döndürüldü)',
                    style: TextStyle(
                      color: AppColors.textMuted,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // Adet
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Text(
              '$quantity adet',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Color extension for darkening
extension ColorExtension on Color {
  Color darken(double amount) {
    final hsl = HSLColor.fromColor(this);
    final darkened = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return darkened.toColor();
  }
}
