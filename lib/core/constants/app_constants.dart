/// Uygulama sabitleri - varsayılan değerler ve limitler
class AppConstants {
  AppConstants._();

  // Varsayılan malzeme değerleri
  static const double defaultThickness = 18.0; // mm
  static const double defaultSawKerf = 3.0; // mm
  static const double edgeBandingThickness = 0.4; // mm - Kenar bandı kalınlığı

  // Varsayılan plaka özellikleri
  static const double defaultPlateWidth = 2950.0; // mm (295 cm)
  static const double defaultPlateHeight = 1210.0; // mm (121 cm)
  static const double defaultPlatePrice = 1500.0; // TL

  // Limitler
  static const int maxShelfCount = 10;
  static const int minShelfCount = 0;
  static const double maxDimension = 5000.0; // mm
  static const double minDimension = 1.0; // mm

  // Validasyon sabitleri
  static const double minWidthMargin = 100.0; // W > 2T + 100
  static const double minDepthMargin = 50.0; // D > T + 50
  static const double minShelfSpacing = 100.0; // Raf arası minimum

  // mm² to m² dönüşüm faktörü
  static const double mmSquaredToMSquared = 1000000.0;
}
