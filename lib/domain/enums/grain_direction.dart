import 'package:hive/hive.dart';

part 'grain_direction.g.dart';

/// Grain (doku) yönü - ahşap plakalarda doku yönü
@HiveType(typeId: 10)
enum GrainDirection {
  @HiveField(0)
  horizontal('Yatay'),
  @HiveField(1)
  vertical('Dikey');

  const GrainDirection(this.displayName);
  
  final String displayName;
}
