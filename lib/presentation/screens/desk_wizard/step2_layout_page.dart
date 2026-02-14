import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/wizard/enums.dart';
import '../../../logic/providers/desk_wizard_provider.dart';

class Step2LayoutPage extends ConsumerWidget {
  const Step2LayoutPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: DeskLayout.values.length,
      itemBuilder: (context, index) {
        final layout = DeskLayout.values[index];
        final isSelected = ref.watch(deskWizardProvider).layout == layout;
        
        return Card(
          elevation: isSelected ? 4 : 1,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
             borderRadius: BorderRadius.circular(12),
             side: isSelected 
              ? BorderSide(color: Theme.of(context).primaryColor, width: 2)
              : BorderSide.none,
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Icon(
              layout == DeskLayout.lShape ? Icons.turn_right : Icons.table_restaurant,
              size: 32,
              color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
            ),
            title: Text(
              layout.displayName(context), 
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Min Genişlik: ${layout.minWidth}cm'),
            trailing: isSelected ? Icon(Icons.check_circle, color: Theme.of(context).primaryColor) : null,
            onTap: () {
              ref.read(deskWizardProvider.notifier).setLayout(layout);
              HapticFeedback.selectionClick();
            },
          ),
        );
      },
    );
  }
}
