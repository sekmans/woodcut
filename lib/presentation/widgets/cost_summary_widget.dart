import 'package:flutter/material.dart';
import '../../domain/models/cutting_plan.dart';
import '../theme/app_theme.dart';
import 'glass_container.dart';
import 'price_tag.dart';

/// Maliyet özeti widget'ı - Cyber Dark Theme
class CostSummaryWidget extends StatelessWidget {
  final CuttingPlan cuttingPlan;

  const CostSummaryWidget({super.key, required this.cuttingPlan});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ana maliyet kartı
            GlassContainer(
              padding: const EdgeInsets.all(24),
              borderColor: AppColors.primary.withOpacity(0.3),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.payments_outlined,
                      size: 32,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Toplam Maliyet',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    cuttingPlan.formattedCost,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${cuttingPlan.totalPlatesUsed} plaka',
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Verimlilik kartı
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    title: 'Verimlilik',
                    value: cuttingPlan.formattedEfficiency,
                    icon: Icons.trending_up,
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    title: 'Fire Oranı',
                    value: cuttingPlan.formattedWaste,
                    icon: Icons.delete_outline,
                    color: AppColors.safetyOrange,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Detay kartı
            GlassContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Detaylı Bilgi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _DetailRow(
                    label: 'Parça Alanı',
                    value: '${cuttingPlan.totalPartsArea.toStringAsFixed(2)} m²',
                  ),
                  Divider(height: 24, color: AppColors.secondary),
                  _DetailRow(
                    label: 'Plaka Alanı',
                    value: '${cuttingPlan.totalPlateArea.toStringAsFixed(2)} m²',
                  ),
                  Divider(height: 24, color: AppColors.secondary),
                  _DetailRow(
                    label: 'Fire Alanı',
                    value: '${cuttingPlan.totalWasteArea.toStringAsFixed(2)} m²',
                    valueColor: AppColors.safetyOrange,
                  ),
                  Divider(height: 24, color: AppColors.secondary),
                  _DetailRow(
                    label: 'Kullanılan Plaka',
                    value: '${cuttingPlan.totalPlatesUsed} adet',
                    valueColor: AppColors.primary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: valueColor ?? AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
