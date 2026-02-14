import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/wizard/enums.dart';
import '../../../logic/providers/desk_wizard_provider.dart';

class Step1PersonaPage extends ConsumerWidget {
  const Step1PersonaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: DeskUserType.values.length,
      itemBuilder: (context, index) {
        final type = DeskUserType.values[index];
        final isSelected = ref.watch(deskWizardProvider).userType == type;
        
        return _PersonaCard(
          type: type,
          isSelected: isSelected,
          onTap: () {
            ref.read(deskWizardProvider.notifier).setUserType(type);
            HapticFeedback.selectionClick();
          },
        );
      },
    );
  }
}

class _PersonaCard extends StatelessWidget {
  final DeskUserType type;
  final bool isSelected;
  final VoidCallback onTap;

  const _PersonaCard({
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${type.displayName(context)} masa tipi',
      hint: 'Seçmek için dokunun',
      selected: isSelected,
      child: Card(
        elevation: isSelected ? 8 : 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isSelected 
            ? BorderSide(color: Theme.of(context).primaryColor, width: 2)
            : BorderSide.none,
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  type.icon,
                  size: 48,
                  color: isSelected ? Theme.of(context).primaryColor : null,
                ),
                const SizedBox(height: 12),
                Text(
                  type.displayName(context),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: isSelected ? FontWeight.bold : null,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  type.description(context),
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
