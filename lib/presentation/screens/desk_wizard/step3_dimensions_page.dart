import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/wizard/desk_wizard_state.dart';
import '../../../logic/providers/desk_wizard_provider.dart';
import 'desk_schematic_painter.dart';

class Step3DimensionsPage extends ConsumerWidget {
  const Step3DimensionsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(deskWizardProvider);
    final dimensions = state.dimensions;
    final warnings = state.warnings;

    // Eğer gerekli veriler yoksa (hot reload vs.)
    if (state.userType == null || state.layout == null) {
      return const Center(child: Text('Lütfen önceki adımları tamamlayın.'));
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Canlı çizim alanı
          SizedBox(
            height: 300,
            child: Stack(
              children: [
                CustomPaint(
                  size: Size.infinite,
                  painter: DeskSchematicPainter(
                    dimensions: dimensions,
                    userType: state.userType!,
                    layout: state.layout!,
                  ),
                ),
                // Uyarı baloncukları
                if (warnings.isNotEmpty)
                  Positioned(
                    top: 0,
                    right: 0,
                    child: _WarningBubble(warnings: warnings),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Slider'lar
          _DimensionSlider(
            label: 'Genişlik',
            value: dimensions.width.toDouble(),
            min: 80,
            max: 200,
            divisions: 24, // 5cm aralık
            unit: 'cm',
            onChanged: (val) {
              ref.read(deskWizardProvider.notifier).setDimensions(
                dimensions.copyWith(width: val.toInt()),
              );
            },
          ),
          const SizedBox(height: 16),
          _DimensionSlider(
            label: 'Derinlik',
            value: dimensions.depth.toDouble(),
            min: 40,
            max: 80,
            divisions: 8, // 5cm aralık
            unit: 'cm',
            onChanged: (val) {
              ref.read(deskWizardProvider.notifier).setDimensions(
                dimensions.copyWith(depth: val.toInt()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _DimensionSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String unit;
  final ValueChanged<double> onChanged;

  const _DimensionSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.unit,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleMedium),
            Text('${value.toInt()} $unit',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged, // Slider zaten optimizasyonlu, debounce opsiyonel
        ),
      ],
    );
  }
}

class _WarningBubble extends StatelessWidget {
  final List<ValidationWarning> warnings;

  const _WarningBubble({required this.warnings});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.red.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red.shade300),
      ),
      constraints: const BoxConstraints(maxWidth: 200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: warnings.map((w) => Row(
          children: [
            const Icon(Icons.warning_amber, color: Colors.red, size: 16),
            const SizedBox(width: 4),
            Expanded(child: Text(w.message, style: const TextStyle(fontSize: 11, color: Colors.red),)),
          ],
        )).toList(),
      ),
    );
  }
}
