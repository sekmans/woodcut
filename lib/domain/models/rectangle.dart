import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'rectangle.freezed.dart';
part 'rectangle.g.dart';

/// Dikdörtgen modeli - bin packing için boş alan
@freezed
@HiveType(typeId: 5)
class Rectangle with _$Rectangle {
  const Rectangle._();

  const factory Rectangle({
    /// X koordinatı (mm)
    @HiveField(0) required double x,
    
    /// Y koordinatı (mm)
    @HiveField(1) required double y,
    
    /// Genişlik (mm)
    @HiveField(2) required double width,
    
    /// Yükseklik (mm)
    @HiveField(3) required double height,
  }) = _Rectangle;

  factory Rectangle.fromJson(Map<String, dynamic> json) =>
      _$RectangleFromJson(json);

  /// Alan (mm²)
  double get area => width * height;

  /// Sağ kenar koordinatı
  double get right => x + width;

  /// Alt kenar koordinatı
  double get bottom => y + height;

  /// Belirli boyuttaki parça bu dikdörtgene sığar mı?
  bool canFit(double partWidth, double partHeight) {
    return width >= partWidth && height >= partHeight;
  }
}
