import 'package:hive/hive.dart';

part 'part_type.g.dart';

/// Parça tipi enum - raf yapısındaki her parça türü
@HiveType(typeId: 11)
enum PartType {
  @HiveField(0)
  sideLeft('Sol Yan', 'YAN'),
  @HiveField(1)
  sideRight('Sağ Yan', 'YAN'),
  @HiveField(2)
  top('Üst Panel', 'ÜST'),
  @HiveField(3)
  bottom('Alt Panel', 'ALT'),
  @HiveField(4)
  shelf('Raf', 'RAF'),
  
  @HiveField(5)
  leg('Ayak', 'AYAK'),
  
  @HiveField(6)
  skirt('Perde', 'PERDE'),
  
  @HiveField(7)
  tableTop('Masa Tablası', 'TABLA'),
  
  @HiveField(8)
  sidePanel('Yan Panel', 'YAN'),

  @HiveField(9)
  backPanel('Arkalık', 'ARK'),

  @HiveField(10)
  door('Kapak', 'KPK'),

  @HiveField(11)
  other('Diğer', 'DİĞER');

  const PartType(this.displayName, this.shortName);
  
  final String displayName;
  final String shortName;
}
