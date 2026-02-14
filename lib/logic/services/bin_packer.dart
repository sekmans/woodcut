import '../../domain/models/part.dart';
import '../../domain/models/plate.dart';
import '../../domain/models/rectangle.dart';
import '../../domain/models/placed_piece.dart';
import '../../domain/models/plate_layout.dart';
import '../../domain/models/cutting_plan.dart';
import '../../core/constants/app_constants.dart';

/// Bin Packing servisi - BFDH + Guillotine Split algoritması
class BinPacker {
  /// Parçaları plakalara yerleştir ve kesim planı oluştur
  CuttingPlan optimize({
    required List<Part> parts,
    required Plate plate,
    required double sawKerf,
  }) {
    if (parts.isEmpty) {
      return CuttingPlan.empty();
    }

    // Kenar bandı kalınlığı
    const edgeBandThickness = AppConstants.edgeBandingThickness;

    // Fix: Expand parts by quantity ve kenar bandı hesapla
    final expandedParts = <Part>[];
    for (final part in parts) {
      for (int i = 0; i < part.quantity; i++) {
        // Kesim ölçüsü (Cut Size) = Net ölçü - bant kalınlıkları
        // Üst/Alt bant = genişlikten düş, Sol/Sağ bant = yükseklikten düş
        double cutWidth = part.finalWidth;
        double cutHeight = part.finalHeight;
        
        if (part.leftEdge) cutWidth -= edgeBandThickness;
        if (part.rightEdge) cutWidth -= edgeBandThickness;
        if (part.topEdge) cutHeight -= edgeBandThickness;
        if (part.bottomEdge) cutHeight -= edgeBandThickness;
        
        // Kesim ölçüsü ile yeni parça oluştur (ancak orijinal ölçüleri de sakla)
        expandedParts.add(part.copyWith(
          quantity: 1,
          // Kesim ölçülerini finalWidth/Height olarak kullan
          finalWidth: cutWidth,
          finalHeight: cutHeight,
          // Orijinal ölçüleri originalWidth/Height'ta sakla (zaten oradallar)
        ));
      }
    }

    // Parçaları yüksekliğe göre azalan sırala
    final sortedParts = _sortByHeightDescending(expandedParts);
    
    // Plaka layoutlarını tutacak liste
    final plateLayouts = <_MutablePlateLayout>[];
    final unplacedParts = <Part>[];
    
    // İlk plakayı oluştur
    plateLayouts.add(_createNewPlate(0, plate));
    
    // Her parçayı yerleştir
    for (final part in sortedParts) {
      bool placed = false;
      
      // Mevcut plakalarda yer ara
      for (final layout in plateLayouts) {
        final fitResult = _findBestFitRectangle(
          part: part,
          plate: plate,
          layout: layout,
          sawKerf: sawKerf,
        );
        
        if (fitResult != null) {
          _placePart(
            part: part,
            fitResult: fitResult,
            layout: layout,
            sawKerf: sawKerf,
          );
          placed = true;
          break;
        }
      }
      
      // Sığmadıysa yeni plaka aç (Ama parça plaka boyutundan büyükse hiç sığmayabilir)
      if (!placed) {
        // Önce bir kez daha yeni plaka ile dene
        final newLayout = _createNewPlate(plateLayouts.length, plate);
        
        final fitResult = _findBestFitRectangle(
          part: part,
          plate: plate,
          layout: newLayout,
          sawKerf: sawKerf,
        );
        
        if (fitResult != null) {
          plateLayouts.add(newLayout);
          _placePart(
            part: part,
            fitResult: fitResult,
            layout: newLayout,
            sawKerf: sawKerf,
          );
          placed = true;
        } else {
          // Hiçbir şekilde sığmıyor
          unplacedParts.add(part);
        }
      }
    }
    
    // Sonuçları hesapla
    return _calculateResults(
      layouts: plateLayouts,
      parts: expandedParts,
      plate: plate,
      unplacedParts: unplacedParts,
    );
  }

  /// Yeni plaka oluştur
  _MutablePlateLayout _createNewPlate(int index, Plate plate) {
    return _MutablePlateLayout(
      plateId: index,
      freeRectangles: [
        Rectangle(x: 0, y: 0, width: plate.width, height: plate.height),
      ],
    );
  }

  /// Parçaları yüksekliğe göre azalan sırala
  List<Part> _sortByHeightDescending(List<Part> parts) {
    final sorted = List<Part>.from(parts);
    // Sort by largest dimension to optimize packing
    sorted.sort((a, b) {
      final maxA = a.finalHeight > a.finalWidth ? a.finalHeight : a.finalWidth;
      final maxB = b.finalHeight > b.finalWidth ? b.finalHeight : b.finalWidth;
      return maxB.compareTo(maxA);
    });
    return sorted;
  }

  /// Best-Fit dikdörtgen bul (minimum waste)
  /// Grain tercihine göre önce tercih edilen yönü dener, sığmazsa alternatifi dener
  _FitResult? _findBestFitRectangle({
    required Part part,
    required Plate plate,
    required _MutablePlateLayout layout,
    required double sawKerf,
  }) {
    // Grain Enforcement - tercih edilen yön
    final preferRotated = part.grainDirection != plate.grainDirection;

    _FitResult? bestFit;
    double minWaste = double.infinity;

    for (final rect in layout.freeRectangles) {
      // Tercih edilen yönü önce dene
      if (preferRotated) {
        // Döndürülmüş hali dene
        final requiredWidthRot = part.finalHeight + sawKerf;
        final requiredHeightRot = part.finalWidth + sawKerf;
        
        if (rect.canFit(requiredWidthRot, requiredHeightRot)) {
          final waste = rect.area - (requiredWidthRot * requiredHeightRot);
          if (waste < minWaste) {
            minWaste = waste;
            bestFit = _FitResult(rect: rect, isRotated: true);
          }
        }
      } else {
        // Standart yönü dene
        final requiredWidthStd = part.finalWidth + sawKerf;
        final requiredHeightStd = part.finalHeight + sawKerf;

        if (rect.canFit(requiredWidthStd, requiredHeightStd)) {
          final waste = rect.area - (requiredWidthStd * requiredHeightStd);
          if (waste < minWaste) {
            minWaste = waste;
            bestFit = _FitResult(rect: rect, isRotated: false);
          }
        }
      }
    }
    
    // Tercih edilen yön sığmadıysa, alternatif yönü dene (grain compromise)
    if (bestFit == null) {
      for (final rect in layout.freeRectangles) {
        if (preferRotated) {
          // Döndürülmemiş hali dene (fallback)
          final requiredWidthStd = part.finalWidth + sawKerf;
          final requiredHeightStd = part.finalHeight + sawKerf;

          if (rect.canFit(requiredWidthStd, requiredHeightStd)) {
            final waste = rect.area - (requiredWidthStd * requiredHeightStd);
            if (waste < minWaste) {
              minWaste = waste;
              bestFit = _FitResult(rect: rect, isRotated: false);
            }
          }
        } else {
          // Döndürülmüş hali dene (fallback)
          final requiredWidthRot = part.finalHeight + sawKerf;
          final requiredHeightRot = part.finalWidth + sawKerf;
          
          if (rect.canFit(requiredWidthRot, requiredHeightRot)) {
            final waste = rect.area - (requiredWidthRot * requiredHeightRot);
            if (waste < minWaste) {
              minWaste = waste;
              bestFit = _FitResult(rect: rect, isRotated: true);
            }
          }
        }
      }
    }
    
    return bestFit;
  }

  /// Parçayı dikdörtgene yerleştir
  void _placePart({
    required Part part,
    required _FitResult fitResult,
    required _MutablePlateLayout layout,
    required double sawKerf,
  }) {
    final rect = fitResult.rect;
    final isRotated = fitResult.isRotated;

    // Determine dimensions used on plate
    final usedWidth = isRotated ? part.finalHeight : part.finalWidth;
    final usedHeight = isRotated ? part.finalWidth : part.finalHeight;

    // Parçayı yerleştir
    final placedPiece = PlacedPiece(
      partId: part.id,
      x: rect.x,
      y: rect.y,
      width: usedWidth,
      height: usedHeight,
      plateIndex: layout.plateId,
      partType: part.type,
      isRotated: isRotated,
    );
    layout.placedPieces.add(placedPiece);
    
    // Guillotine split uygula
    _guillotineSplit(
      rect: rect,
      usedWidth: usedWidth,
      usedHeight: usedHeight,
      layout: layout,
      sawKerf: sawKerf,
    );
  }

  /// Guillotine split - dikdörtgeni böl
  void _guillotineSplit({
    required Rectangle rect,
    required double usedWidth,
    required double usedHeight,
    required _MutablePlateLayout layout,
    required double sawKerf,
  }) {
    // Parça + kerf alanı
    final occupiedWidth = usedWidth + sawKerf;
    final occupiedHeight = usedHeight + sawKerf;
    
    // Kalan alanlar
    final remainingWidth = rect.width - occupiedWidth;
    final remainingHeight = rect.height - occupiedHeight;
    
    // Kullanılan dikdörtgeni kaldır
    layout.freeRectangles.remove(rect);
    
    // Daha uzun kenarı koru stratejisi
    if (remainingWidth > remainingHeight) {
      // Dikey kesim öncelikli
      
      // Sağ dikdörtgen (tam yükseklik)
      if (remainingWidth >= sawKerf * 2) {
        layout.freeRectangles.add(Rectangle(
          x: rect.x + occupiedWidth,
          y: rect.y,
          width: remainingWidth,
          height: rect.height,
        ));
      }
      
      // Alt dikdörtgen (sadece parça genişliği kadar)
      if (remainingHeight >= sawKerf * 2) {
        layout.freeRectangles.add(Rectangle(
          x: rect.x,
          y: rect.y + occupiedHeight,
          width: occupiedWidth,
          height: remainingHeight,
        ));
      }
    } else {
      // Yatay kesim öncelikli
      
      // Alt dikdörtgen (tam genişlik)
      if (remainingHeight >= sawKerf * 2) {
        layout.freeRectangles.add(Rectangle(
          x: rect.x,
          y: rect.y + occupiedHeight,
          width: rect.width,
          height: remainingHeight,
        ));
      }
      
      // Sağ dikdörtgen (sadece parça yüksekliği kadar)
      if (remainingWidth >= sawKerf * 2) {
        layout.freeRectangles.add(Rectangle(
          x: rect.x + occupiedWidth,
          y: rect.y,
          width: remainingWidth,
          height: occupiedHeight,
        ));
      }
    }
  }

  /// Dikdörtgenleri birleştir
  List<Rectangle> _mergeRectangles(List<Rectangle> rectangles) {
    if (rectangles.isEmpty) return [];
    
    List<Rectangle> current = List.from(rectangles);
    bool merged = true;
    
    while (merged) {
      merged = false;
      for (int i = 0; i < current.length; i++) {
        for (int j = i + 1; j < current.length; j++) {
          final r1 = current[i];
          final r2 = current[j];
          
          Rectangle? union;
          // Dikey birleştirme (Aynı X ve genişlik, bitişik Y)
          if (r1.x == r2.x && r1.width == r2.width) {
            if (r1.bottom == r2.y) {
              union = Rectangle(x: r1.x, y: r1.y, width: r1.width, height: r1.height + r2.height);
            } else if (r2.bottom == r1.y) {
              union = Rectangle(x: r1.x, y: r2.y, width: r1.width, height: r1.height + r2.height);
            }
          }
          // Yatay birleştirme (Aynı Y ve yükseklik, bitişik X)
          else if (r1.y == r2.y && r1.height == r2.height) {
            if (r1.right == r2.x) {
              union = Rectangle(x: r1.x, y: r1.y, width: r1.width + r2.width, height: r1.height);
            } else if (r2.right == r1.x) {
              union = Rectangle(x: r2.x, y: r1.y, width: r1.width + r2.width, height: r1.height);
            }
          }

          if (union != null) {
            current.removeAt(j);
            current.removeAt(i);
            current.add(union);
            merged = true;
            break;
          }
        }
        if (merged) break;
      }
    }
    
    return current;
  }

  /// Sonuçları hesapla
  CuttingPlan _calculateResults({
    required List<_MutablePlateLayout> layouts,
    required List<Part> parts,
    required Plate plate,
    required List<Part> unplacedParts,
  }) {
    // Toplam parça alanı (mm²)
    double totalPartsArea = 0;
    // Yerleştirilen parçaların alanını hesapla
    for (final layout in layouts) {
        for (final piece in layout.placedPieces) {
            totalPartsArea += piece.areaInSquareMm;
        }
    }
    
    // Toplam plaka alanı (mm²)
    final totalPlateArea = layouts.length * plate.areaInSquareMm;
    
    // Fire alanı
    final totalWasteArea = totalPlateArea - totalPartsArea;
    
    // Fire oranı (%)
    final wastePercentage = totalPlateArea > 0 ? (totalWasteArea / totalPlateArea) * 100 : 0.0;
    
    // Verimlilik (%)
    final efficiency = totalPlateArea > 0 ? (totalPartsArea / totalPlateArea) * 100 : 0.0;
    
    // Toplam maliyet
    final totalCost = layouts.length * plate.pricePerPlate;
    
    // PlateLayout listesi oluştur
    final plateLayouts = layouts.map((layout) {
      final usedArea = layout.placedPieces.fold<double>(
        0,
        (sum, piece) => sum + piece.areaInSquareMm,
      );
      
      // Boş alanları birleştir ve firez parçalarını bul
      final mergedRects = _mergeRectangles(layout.freeRectangles);
      final firezRects = mergedRects.where((rect) => 
        rect.width >= 200 && rect.height >= 200 // 20cm x 20cm eşiği
      ).toList();

      return PlateLayout(
        plateId: layout.plateId,
        placedPieces: layout.placedPieces,
        freeRectangles: layout.freeRectangles,
        usedArea: usedArea / AppConstants.mmSquaredToMSquared,
        wasteArea: (plate.areaInSquareMm - usedArea) / AppConstants.mmSquaredToMSquared,
        firezRectangles: firezRects,
      );
    }).toList();
    
    return CuttingPlan(
      plates: plateLayouts,
      totalPlatesUsed: layouts.length,
      totalPartsArea: totalPartsArea / AppConstants.mmSquaredToMSquared,
      totalPlateArea: totalPlateArea / AppConstants.mmSquaredToMSquared,
      totalWasteArea: totalWasteArea / AppConstants.mmSquaredToMSquared,
      wastePercentage: wastePercentage,
      efficiency: efficiency,
      totalCost: totalCost,
      unplacedParts: unplacedParts,
    );
  }
}

/// İç kullanım için değiştirilebilir plaka layout
class _MutablePlateLayout {
  final int plateId;
  final List<PlacedPiece> placedPieces = [];
  List<Rectangle> freeRectangles;
  
  _MutablePlateLayout({
    required this.plateId,
    required this.freeRectangles,
  });
}

/// Helper class for fit result
class _FitResult {
  final Rectangle rect;
  final bool isRotated;

  _FitResult({required this.rect, required this.isRotated});
}
