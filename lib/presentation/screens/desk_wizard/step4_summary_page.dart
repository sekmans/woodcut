import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../logic/providers/desk_wizard_provider.dart';

class Step4SummaryPage extends ConsumerWidget {
  const Step4SummaryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(deskWizardProvider);
    final recipe = state.generatedRecipe;

    if (recipe == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Özet Kartı
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Toplam Tahmini Maliyet',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '${recipe.estimate.totalCost.toStringAsFixed(2)} ${recipe.estimate.currency}',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const Divider(),
                Text('Malzeme: ${state.material.name}'),
                Text('Toplam Parça: ${recipe.parts.length}'),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        const Text('Kesim Listesi', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),

        // Parça Listesi
        ...recipe.parts.map((part) => Card(
          elevation: 1,
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text(part.name),
            subtitle: Text('${part.width} x ${part.length} cm - ${part.quantity} Adet'),
            trailing: part.needsEdgeBanding 
              ? const Tooltip(message: 'Kenar Bantlı', child: Icon(Icons.border_style, size: 16)) 
              : null,
          ),
        )),

        if (recipe.hardware.additionalItems.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text('Ekstra Malzemeler', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...recipe.hardware.additionalItems.map((item) => ListTile(
            leading: const Icon(Icons.check),
            title: Text(item),
            dense: true,
          )),
        ]
      ],
    );
  }
}
