import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'domain/models/project.dart';
import 'domain/models/part.dart';
import 'domain/models/material.dart' as app_material;
import 'domain/models/plate.dart';
import 'domain/models/cutting_plan.dart';
import 'domain/models/plate_layout.dart';
import 'domain/models/placed_piece.dart';
import 'domain/models/rectangle.dart';
import 'domain/enums/grain_direction.dart';
import 'domain/enums/part_type.dart';
import 'logic/providers/project_provider.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Hive başlat
  await Hive.initFlutter();
  
  // Adapter'ları kaydet
  Hive.registerAdapter(GrainDirectionAdapter());
  Hive.registerAdapter(PartTypeAdapter());
  Hive.registerAdapter(app_material.MaterialAdapter());
  Hive.registerAdapter(PlateAdapter());
  Hive.registerAdapter(PartAdapter());
  Hive.registerAdapter(PlacedPieceAdapter());
  Hive.registerAdapter(RectangleAdapter());
  Hive.registerAdapter(PlateLayoutAdapter());
  Hive.registerAdapter(CuttingPlanAdapter());
  Hive.registerAdapter(ProjectAdapter());
  
  // Projects kutusunu aç
  final projectBox = await Hive.openBox<Project>(projectsBoxName);
  
  runApp(
    ProviderScope(
      overrides: [
        projectBoxProvider.overrideWithValue(projectBox),
      ],
      child: const WoodCutApp(),
    ),
  );
}

class WoodCutApp extends StatelessWidget {
  const WoodCutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WoodCut - Ahşap Kesim Optimizasyonu',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
