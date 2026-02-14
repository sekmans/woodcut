import 'package:uuid/uuid.dart';
import '../models/part.dart';
import '../enums/part_type.dart';
import '../enums/grain_direction.dart';

class CornerShelvesScenario {
  // Input Dimensions (cm)
  final double height;
  final double widthA; // Facing Wall
  final double depthA;
  final double widthB; // Right Wall
  final double depthB;
  final double thickness; // mm, default 18
  
  // Calculated Properties
  final int shelfCount;

  CornerShelvesScenario({
    required this.height,
    required this.widthA,
    required this.depthA,
    required this.widthB,
    required this.depthB,
    this.thickness = 18,
    this.shelfCount = 7,
  });

  List<Part> generateParts() {
    final List<Part> parts = [];
    final uuid = const Uuid();

    // --- Module A (Facing) ---
    // Sides: 2 pcs @ height * depthA (Left & Right sides)
    // Convert cm to mm for internal model
    final sideAWidthMm = depthA * 10;
    final sideAHeightMm = height * 10;

    parts.add(Part(
      id: uuid.v4(),
      type: PartType.sideLeft, // Generic side type
      originalWidth: sideAWidthMm,
      originalHeight: sideAHeightMm,
      finalWidth: sideAWidthMm,
      finalHeight: sideAHeightMm,
      quantity: 2, // Two side panels for box construction
      grainDirection: GrainDirection.vertical,
    ));

    // Shelves A: quantity shelfCount
    // Width = widthA(cm)*10 - 2*thickness(mm) (Corrected for two sides)
    final shelfAWidthMm = (widthA * 10) - (2 * thickness);
    final shelfADepthMm = depthA * 10;

    parts.add(Part(
      id: uuid.v4(),
      type: PartType.shelf,
      originalWidth: shelfAWidthMm,
      originalHeight: shelfADepthMm,
      finalWidth: shelfAWidthMm,
      finalHeight: shelfADepthMm,
      quantity: shelfCount,
      grainDirection: GrainDirection.horizontal,
    ));

    // --- Module B (Right) ---
    // Sides: 2 pcs @ height * depthB (Left & Right sides)
    final sideBWidthMm = depthB * 10;
    final sideBHeightMm = height * 10;

    parts.add(Part(
      id: uuid.v4(),
      type: PartType.sideRight, // Generic side type
      originalWidth: sideBWidthMm,
      originalHeight: sideBHeightMm,
      finalWidth: sideBWidthMm,
      finalHeight: sideBHeightMm,
      quantity: 2, // Two side panels for box construction
      grainDirection: GrainDirection.vertical,
    ));

    // Shelves B: quantity shelfCount
    // Effective Width B (cm) = widthB - depthA
    // Shelf Width B (mm) = (Effective Width * 10) - (2 * thickness)
    final effectiveWidthBCm = widthB - depthA;
    final shelfBWidthMm = (effectiveWidthBCm * 10) - (2 * thickness);
    final shelfBDepthMm = depthB * 10;

    parts.add(Part(
      id: uuid.v4(),
      type: PartType.shelf,
      originalWidth: shelfBWidthMm,
      originalHeight: shelfBDepthMm,
      finalWidth: shelfBWidthMm,
      finalHeight: shelfBDepthMm,
      quantity: shelfCount,
      grainDirection: GrainDirection.horizontal,
    ));

    return parts;
  }
}
