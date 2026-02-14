import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../domain/wizard/desk_wizard_state.dart';
import '../../domain/wizard/desk_recipe.dart';
import '../../domain/wizard/enums.dart';

part 'smart_desk_scenario.g.dart';

@riverpod
class SmartDeskScenario extends _$SmartDeskScenario {
  @override
  void build() {
    // Stateless provider for logic
  }

  Future<DeskRecipe> generate(DeskWizardState wizardState) async {
    // Simüle edilmiş asenkron işlem
    await Future.delayed(const Duration(milliseconds: 500));

    final parts = <WizardPart>[];
    final warnings = <ValidationWarning>[];

    // Ana tabla
    parts.add(WizardPart(
      name: 'Ana Tabla',
      width: wizardState.dimensions.depth,
      length: wizardState.dimensions.width,
      quantity: 1,
      material: wizardState.material,
      needsEdgeBanding: true,
    ));

    // Kullanıcı tipine özel parçalar
    switch (wizardState.userType) {
      case DeskUserType.gamer:
        parts.add(_createCaseShelf());
        parts.add(_createCableManagementTray());
        break;
      case DeskUserType.student:
        if (wizardState.wantsDrawers) {
          parts.addAll(_createDrawerParts(wizardState));
        }
        break;
      case DeskUserType.office:
      case DeskUserType.child:
      case null:
        // Ekstra parça yok
        break;
    }

    // Ayak/Gövde yapısı layout'a göre
    if (wizardState.layout == DeskLayout.lShape) {
       // L dönüş parçası
       parts.add(WizardPart(
         name: 'L Dönüş Tablası',
         width: wizardState.dimensions.depth,
         length: 100, // Standart dönüş
         quantity: 1,
         material: wizardState.material,
         needsEdgeBanding: true,
       ));
    } else {
      // Düz masa yan ayakları
      // Basitçe: Yükseklik - Malzeme Kalınlığı
      // MaterialTier'ın gerçek kalınlık bilgisi yok, 18mm varsayalım.
      parts.add(WizardPart(
        name: 'Sol Ayak',
        width: wizardState.dimensions.depth,
        length: wizardState.dimensions.height - 2,
        quantity: 1,
        material: wizardState.material,
         needsEdgeBanding: true,
      ));
      parts.add(WizardPart(
        name: 'Sağ Ayak',
        width: wizardState.dimensions.depth,
        length: wizardState.dimensions.height - 2,
        quantity: 1,
        material: wizardState.material,
         needsEdgeBanding: true,
      ));
      // Perde
      parts.add(WizardPart(
        name: 'Perde (Arkalık)',
        width: 40, // 40cm yükseklik
        length: wizardState.dimensions.width - 4, // Ayaklar arası
        quantity: 1,
        material: wizardState.material,
      ));
    }

    // Donanım hesaplama
    final hardware = _calculateHardware(parts, wizardState);

    // Maliyet tahmini
    final estimate = _calculateCost(parts, hardware, wizardState.material);

    return DeskRecipe(
      id: const Uuid().v4(),
      parts: parts,
      hardware: hardware,
      warnings: [...wizardState.warnings, ...warnings],
      estimate: estimate,
      createdAt: DateTime.now(),
    );
  }

  HardwareList _calculateHardware(List<WizardPart> parts, DeskWizardState state) {
    final totalParts = parts.fold<int>(0, (sum, p) => sum + p.quantity);
    final totalPerimeter = parts.fold<double>(
      0.0,
      (sum, p) => sum + ((p.width + p.length) * 2 * p.quantity / 100),
    );

    return HardwareList(
      screws4x50: totalParts * 8, // Parça başı 8 vida
      lBrackets: (totalParts / 2).ceil(),
      edgeBandingMeters: totalPerimeter * 1.1, // %10 fire payı
      additionalItems: state.userType == DeskUserType.gamer 
        ? ['Kablo organizeri', 'RGB LED şerit (opsiyonel)']
        : [],
    );
  }

  CostEstimate _calculateCost(List<WizardPart> parts, HardwareList hardware, MaterialTier tier) {
     // Basit maliyet hesabı
     // m2 fiyatı (baz) * tier multiplier
     const baseM2Price = 500.0; // TL
     final totalAreaM2 = parts.fold<double>(0, (sum, p) => sum + (p.width * p.length * p.quantity / 10000));
     
     final materialCost = totalAreaM2 * baseM2Price * tier.priceMultiplier;
     final laborCost = materialCost * 0.4; // %40 işçilik
     
     return CostEstimate(
       totalCost: materialCost + laborCost,
       materialCost: materialCost,
       laborCost: laborCost,
       currency: 'TL',
     );
  }

  WizardPart _createCaseShelf() => WizardPart(
    name: 'Kasa Rafı',
    width: 25,
    length: 40,
    quantity: 1,
    material: MaterialTier.standard,
    notes: 'Ana masanın altına monte edilir',
  );

  WizardPart _createCableManagementTray() => WizardPart(
    name: 'Kablo Tavası',
    width: 15,
    length: 60,
    quantity: 1,
    material: MaterialTier.economy, // Görünmeyen parça
    notes: 'Masa altına gizli montaj',
  );

  List<WizardPart> _createDrawerParts(DeskWizardState state) {
    // Basit bir çekmece ünitesi
    return [
      WizardPart(name: 'Keson Yan', width: state.dimensions.depth, length: 70, quantity: 2, material: state.material),
      WizardPart(name: 'Keson Üst/Alt', width: state.dimensions.depth, length: 40, quantity: 2, material: state.material),
      WizardPart(name: 'Çekmece Kapak', width: 40, length: 20, quantity: 3, material: state.material, needsEdgeBanding: true),
    ];
  }
}
