import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/part.dart';
import '../../domain/models/cutting_plan.dart';
import '../widgets/part_list_widget.dart';
import '../widgets/cost_summary_widget.dart';
import '../widgets/cutting_diagram_painter.dart';
import '../widgets/glass_container.dart';
import '../widgets/price_tag.dart';
import '../../logic/services/pdf_service.dart';
import '../../logic/providers/project_provider.dart';
import '../theme/app_theme.dart';

/// Sonuç ekranı - hesaplama sonuçlarını gösterir
class ResultScreen extends ConsumerStatefulWidget {
  final List<Part> parts;
  final CuttingPlan cuttingPlan;
  final double plateWidth;
  final double plateHeight;

  const ResultScreen({
    super.key,
    required this.parts,
    required this.cuttingPlan,
    required this.plateWidth,
    required this.plateHeight,
  });

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Hesaplama Sonucu'),
        actions: [
          IconButton(
            onPressed: () async {
              final project = ref.read(projectProvider);
              await PdfService().generateAndShareReport(project);
            },
            icon: const Icon(Icons.picture_as_pdf, color: AppColors.primary),
            tooltip: 'PDF Raporu',
          ),
          TextButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.add, color: AppColors.primary),
            label: const Text(
              'Yeni',
              style: TextStyle(color: AppColors.primary),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textMuted,
          indicatorColor: AppColors.primary,
          tabs: const [
            Tab(text: 'PARÇALAR', icon: Icon(Icons.list_alt, size: 20)),
            Tab(text: 'KESİM PLANI', icon: Icon(Icons.grid_on, size: 20)),
            // Tab(text: 'MALİYET', icon: Icon(Icons.payments, size: 20)),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Header Stats
            _buildHeaderStats(),
            
            // Tab Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Parça listesi
                  PartListWidget(parts: widget.parts),

                  // Kesim planı
                  _buildCuttingPlanTab(),

                  // Maliyet özeti
                  // CostSummaryWidget(cuttingPlan: widget.cuttingPlan),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.secondary.withOpacity(0.5)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Kullanılan Plaka
          _buildStatItem(
            icon: Icons.grid_on,
            label: 'Kullanılan Plaka',
            value: '${widget.cuttingPlan.totalPlatesUsed}',
            valueColor: AppColors.primary,
          ),
          
          // Fire %
          _buildStatItem(
            icon: Icons.pie_chart_outline,
            label: 'Fire Oranı',
            value: '%${widget.cuttingPlan.wastePercentage.toStringAsFixed(1)}',
            valueColor: widget.cuttingPlan.wastePercentage > 20 
                ? AppColors.safetyOrange 
                : AppColors.textPrimary,
          ),
          
          // Toplam Maliyet GİZLENDİ
          // Column(
          //   mainAxisSize: MainAxisSize.min,
          //   children: [
          //     Row(
          //       mainAxisSize: MainAxisSize.min,
          //       children: [
          //         const Icon(Icons.payments, color: AppColors.textSecondary, size: 16),
          //         const SizedBox(width: 4),
          //         const Text(
          //           'Toplam',
          //           style: TextStyle(
          //             color: AppColors.textSecondary,
          //             fontSize: 10,
          //           ),
          //         ),
          //       ],
          //     ),
          //     const SizedBox(height: 4),
          //     PriceTag(
          //       amount: widget.cuttingPlan.totalCost,
          //       isCompact: true,
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildCuttingPlanTab() {
    final plates = widget.cuttingPlan.plates;

    if (plates.isEmpty) {
      return const Center(
        child: Text(
          'Kesim planı oluşturulamadı',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }

    return Column(
      children: [
        // Sığmayan parça uyarısı
        if (widget.cuttingPlan.unplacedParts.isNotEmpty)
          Container(
            padding: const EdgeInsets.all(12),
            color: AppColors.safetyOrange.withOpacity(0.2),
            child: Row(
              children: [
                const Icon(Icons.warning_amber, color: AppColors.safetyOrange),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '⚠️ ${widget.cuttingPlan.unplacedParts.length} parça plakaya sığmadı!',
                    style: const TextStyle(
                      color: AppColors.safetyOrange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        // Plaka boyutu bilgisi
        Container(
          padding: const EdgeInsets.all(8),
          color: AppColors.surface,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.info_outline, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: 8),
              Text(
                'Plaka Boyutu: ${widget.plateWidth.toInt()} × ${widget.plateHeight.toInt()} mm',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
        // Kesim diyagramı
        Expanded(
          child: PageView.builder(
            itemCount: plates.length,
            itemBuilder: (context, index) {
              final plateLayout = plates[index];
              return CuttingDiagramWidget(
                plateLayout: plateLayout,
                plateWidth: widget.plateWidth,
                plateHeight: widget.plateHeight,
                plateIndex: index,
                totalPlates: plates.length,
              );
            },
          ),
        ),
        // Export PDF Button
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                final project = ref.read(projectProvider);
                await PdfService().generateAndShareReport(project);
              },
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('PDF Dışa Aktar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.background,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
