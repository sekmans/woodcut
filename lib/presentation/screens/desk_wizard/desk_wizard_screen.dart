import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../logic/providers/desk_wizard_provider.dart';
import 'step1_persona_page.dart';
import 'step2_layout_page.dart';
import 'step3_dimensions_page.dart';
import 'step4_summary_page.dart';

class DeskWizardScreen extends ConsumerStatefulWidget {
  const DeskWizardScreen({super.key});

  @override
  ConsumerState<DeskWizardScreen> createState() => _DeskWizardScreenState();
}

class _DeskWizardScreenState extends ConsumerState<DeskWizardScreen> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showResetDialog(BuildContext context, DeskWizard notifier) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sıfırla'),
        content: const Text('Tüm seçimleriniz kaybolacak. Emin misiniz?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('İptal')),
          TextButton(
            onPressed: () {
              notifier.reset();
              Navigator.pop(context);
            },
            child: const Text('Sıfırla'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(deskWizardProvider);
    final notifier = ref.read(deskWizardProvider.notifier);

    // Sekronizasyon: Provider step değişince PageView'da değişsin
    ref.listen(deskWizardProvider.select((s) => s.currentStep), (_, next) {
      if (_pageController.hasClients) {
        _pageController.animateToPage(
          next, 
          duration: const Duration(milliseconds: 300), 
          curve: Curves.easeInOut,
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Akıllı Masa Sihirbazı'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _showResetDialog(context, notifier),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress indicator
          LinearProgressIndicator(
            value: (state.currentStep + 1) / 4,
            backgroundColor: Colors.grey.shade200,
          ),
          
          // Adım başlığı ve PageView
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(), // Sadece butonlarla geçiş
              children: const [
                Step1PersonaPage(),
                Step2LayoutPage(),
                Step3DimensionsPage(),
                Step4SummaryPage(),
              ],
            ),
          ),
          
          // Navigation buttons
          _NavigationButtons(
            currentStep: state.currentStep,
            onNext: () {
              if (state.currentStep == 2) {
                 // Sonraki adım özet, recipe generate et
                 notifier.generateRecipe();
              }
              notifier.nextStep();
            },
            onBack: notifier.previousStep,
          ),
        ],
      ),
    );
  }
}

class _NavigationButtons extends StatelessWidget {
  final int currentStep;
  final VoidCallback onNext;
  final VoidCallback onBack;

  const _NavigationButtons({
    required this.currentStep,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (currentStep > 0)
            ElevatedButton.icon(
               onPressed: onBack,
               icon: const Icon(Icons.arrow_back),
               label: const Text('Geri'),
               style: ElevatedButton.styleFrom(
                 backgroundColor: Colors.grey.shade200, 
                 foregroundColor: Colors.black,
               ),
            )
          else
            const SizedBox.shrink(),
            
          if (currentStep < 3)
            ElevatedButton.icon(
               onPressed: onNext,
               icon: const Icon(Icons.arrow_forward),
               label: const Text('İleri'),
               style: ElevatedButton.styleFrom(
                 backgroundColor: Theme.of(context).primaryColor, 
                 foregroundColor: Colors.white,
               ),
            )
          else
            ElevatedButton.icon(
              onPressed: () {
                // Kaydet veya paylaş aksiyonu
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Proje kaydedildi (Demo)')));
                Navigator.pop(context);
              },
              icon: const Icon(Icons.check),
              label: const Text('Tamamla'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
            )
        ],
      ),
    );
  }
}
