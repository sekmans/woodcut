
import 'package:uuid/uuid.dart';
import 'lib/domain/models/part.dart';
import 'lib/domain/models/plate.dart';
import 'lib/logic/services/bin_packer.dart';
import 'lib/domain/enums/part_type.dart';
import 'lib/domain/enums/grain_direction.dart';

void main() {
  final uuid = Uuid();
  final packer = BinPacker();
  
  // User Case:
  // Plate: 2950 x 1210 (Grain: Horizontal - assumes 2950 is width)
  // Parts:
  // 1. Sol Yan (350x2400) - qty 2, Grain: Vertical
  // 2. Sağ Yan (200x2400) - qty 2, Grain: Vertical
  // 3. Ara Raf (864x350) - qty 7, Grain: Horizontal
  // 4. Ara Raf (644x200) - qty 7, Grain: Horizontal
  
  final parts = <Part>[];
  
  parts.add(Part(
    id: 'side-left',
    type: PartType.sideLeft,
    originalWidth: 350,
    originalHeight: 2400,
    finalWidth: 350,
    finalHeight: 2400,
    quantity: 2,
    grainDirection: GrainDirection.vertical,
  ));

  parts.add(Part(
    id: 'side-right',
    type: PartType.sideRight,
    originalWidth: 200,
    originalHeight: 2400,
    finalWidth: 200,
    finalHeight: 2400,
    quantity: 2,
    grainDirection: GrainDirection.vertical,
  ));

  parts.add(Part(
    id: 'shelf-a',
    type: PartType.shelf,
    originalWidth: 864,
    originalHeight: 350,
    finalWidth: 864,
    finalHeight: 350,
    quantity: 7,
    grainDirection: GrainDirection.horizontal,
  ));

  parts.add(Part(
    id: 'shelf-b',
    type: PartType.shelf,
    originalWidth: 644,
    originalHeight: 200,
    finalWidth: 644,
    finalHeight: 200,
    quantity: 7,
    grainDirection: GrainDirection.horizontal,
  ));

  final plate = Plate(
    width: 2950,
    height: 1210,
    grainDirection: GrainDirection.horizontal,
    pricePerPlate: 1500,
  );
  
  print('Running packer with Plate: ${plate.width}x${plate.height}');
  print('Total input part types: ${parts.length}');

  final result = packer.optimize(
    parts: parts,
    plate: plate,
    sawKerf: 3.0,
  );
  
  print('-------------------------------- Results --------------------------------');
  print('Total Plates Used: ${result.totalPlatesUsed}');
  print('Efficiency: ${result.efficiency.toStringAsFixed(2)}%');
  
  int totalPlaced = 0;
  for (int i = 0; i < result.plates.length; i++) {
    final p = result.plates[i];
    print('Plate $i: Pieces: ${p.placedPieces.length}');
    totalPlaced += p.placedPieces.length;
  }
  print('Total Pieces Placed: $totalPlaced');
  print('Unplaced Pieces: ${result.unplacedParts.length}');
  
  if (result.unplacedParts.isNotEmpty) {
      for (var up in result.unplacedParts) {
          print('  - Unplaced: ${up.id} (${up.finalWidth}x${up.finalHeight})');
      }
  }
}
