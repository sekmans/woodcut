import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'input_screen.dart';
import 'corner_shelves_screen.dart';
import 'interactive_desk_screen.dart';
import 'tv_unit_designer_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/cyber_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }


  String _getGreeting() {
    return 'Merhaba';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: 40), // mb-10 equivalent
              
              // Module Cards Grid - HTML style (Grid 1 col mobile, 2 col md)
              // Since we are mobile first, we use Column or LayoutBuilder
              LayoutBuilder(
                builder: (context, constraints) {
                  // Eğer genişlik 600'den büyükse 2 kolon (tablet/desktop)
                  if (constraints.maxWidth > 600) {
                     return GridView.count(
                       crossAxisCount: 2,
                       shrinkWrap: true,
                       crossAxisSpacing: 16,
                       mainAxisSpacing: 16,
                       childAspectRatio: 1.5,
                       physics: const NeverScrollableScrollPhysics(),
                       children: _getCards(),
                     );
                  }
                  return Column(
                    children: _getCards().map((card) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: card,
                    )).toList(),
                  );
                },
              ),
              
              const SizedBox(height: 24),
              
              // Recent Projects (HTML'de var, bizde henüz data yok ama görsel olarak ekleyebiliriz veya şimdilik boş bırakabiliriz)
              // Kullanıcı "anasayfa toplam proje ve tasarruf alanı kaldır" dedi.
              // Recent projects listesi HTML'de var, onu eklememi istemedi, sadece stats kaldır dedi.
              // Şimdilik sadece kartları yapalım.
              
            ],
          ),
        ),
      ),
    );
  }
  
  List<Widget> _getCards() {
    return [
      // Card 1: Smart Desk Designer (Amber Theme)
      CyberModuleCard(
        title: 'Akıllı Masa\nTasarımcısı',
        subtitle: 'Yeni bir tasarıma başla',
        icon: Icons.table_restaurant,
        primaryColor: AppColors.secondary, // Amber
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const InteractiveDeskScreen()),
        ),
      ),
      
      // Card 2: Classic Shelf Calculation (Orange Theme)
      CyberModuleCard(
        title: 'Klasik Raf\nHesaplama',
        subtitle: 'Serbest kesim & raf planla',
        icon: Icons.straighten,
        primaryColor: AppColors.primary, // Orange
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const InputScreen()),
        ),
      ),

      // Card 3: Corner Shelves (Amber Theme default)
      CyberModuleCard(
        title: 'Köşe Raf\nSihirbazı',
        subtitle: 'L-şeklinde raf hesapla',
        icon: Icons.view_in_ar,
        primaryColor: AppColors.secondary,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CornerShelvesScreen()),
        ),
      ),

      // Card 4: TV Unit Designer (Cyber Green/Industrial Theme)
      CyberModuleCard(
        title: 'TV Ünitesi\nTasarımcısı',
        subtitle: 'Modern & Retro üniteler',
        icon: Icons.tv,
        primaryColor: const Color(0xFF53d22d), // Cyber Green
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TvUnitDesignerScreen()),
        ),
      ),
    ];
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Menu & Profile icons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             // Menu Button
             Container(
               width: 48,
               height: 48,
               decoration: BoxDecoration(
                 shape: BoxShape.circle,
                 color: AppColors.surfaceDark, // Koyu Ahşap Buton
                 border: Border.all(color: AppColors.glassBorder),
                 boxShadow: [
                   BoxShadow(
                     color: AppColors.surfaceHighlight.withOpacity(0.3),
                     blurRadius: 8,
                     offset: const Offset(0, 4),
                   )
                 ]
               ),
               child: const Icon(Icons.menu, color: Color(0xFFf3e9dc)), // Off-white icon
             ),
             
             // Profile
             Container(
               width: 48,
               height: 48,
               decoration: BoxDecoration(
                 shape: BoxShape.circle,
                 border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                 image: const DecorationImage(
                   image: AssetImage('assets/images/logo.png'), 
                   fit: BoxFit.cover,
                 ),
               ),
             ),
          ],
        ),
        const SizedBox(height: 24),
        
        // Dynamic Greeting
        Text(
          '${_getGreeting()},',
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.textMain, // Koyu Kahve
            height: 1.1,
            shadows: [], // Text shadow yok
          ),
        ),
        Stack(
          children: [
             // Underline decoration
             Positioned(
               bottom: 4,
               left: 0,
               right: 0,
               height: 6,
               child: Container(color: AppColors.primary.withOpacity(0.2)), // Kalın turuncu alt çizgi
             ),
             const Text(
              'Usta',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: AppColors.primary, // Turuncu
                height: 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
