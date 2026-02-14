import '../../core/constants/app_constants.dart';
import '../../domain/models/plate.dart';

/// Validasyon sonucu - hata mesajı veya null (geçerli)
class ValidationResult {
  final bool isValid;
  final String? errorMessage;
  final String? suggestion;

  const ValidationResult.valid()
      : isValid = true,
        errorMessage = null,
        suggestion = null;

  const ValidationResult.invalid(this.errorMessage, [this.suggestion])
      : isValid = false;
}

/// Proje validatörü - 3 seviyeli validasyon
class ProjectValidator {
  final Plate plate;
  final double thickness;
  final double sawKerf;

  ProjectValidator({
    required this.plate,
    required this.thickness,
    required this.sawKerf,
  });

  /// Tüm validasyonları çalıştır
  ValidationResult validateAll({
    required double width,
    required double height,
    required double depth,
    required int shelfCount,
  }) {
    // Seviye 1: Temel Aritmetik
    var result = validateBasic(width: width, height: height, depth: depth);
    if (!result.isValid) return result;

    result = validateShelfCount(shelfCount);
    if (!result.isValid) return result;

    // Seviye 2: Yapısal Fizibilite
    result = validateStructural(
      width: width,
      height: height,
      depth: depth,
      shelfCount: shelfCount,
    );
    if (!result.isValid) return result;

    // Seviye 3: Üretim Fizibilitesi
    result = validateProduction(
      width: width,
      height: height,
      depth: depth,
    );
    if (!result.isValid) return result;

    return const ValidationResult.valid();
  }

  /// Seviye 1: Temel aritmetik kontrolleri
  ValidationResult validateBasic({
    required double width,
    required double height,
    required double depth,
  }) {
    // Pozitif değer kontrolü
    if (width <= 0) {
      return const ValidationResult.invalid(
        'Genişlik 0\'dan büyük olmalıdır',
      );
    }
    if (height <= 0) {
      return const ValidationResult.invalid(
        'Yükseklik 0\'dan büyük olmalıdır',
      );
    }
    if (depth <= 0) {
      return const ValidationResult.invalid(
        'Derinlik 0\'dan büyük olmalıdır',
      );
    }

    // Maksimum sınır kontrolü
    if (width > AppConstants.maxDimension) {
      return ValidationResult.invalid(
        'Genişlik ${AppConstants.maxDimension.toInt()} mm\'den küçük olmalıdır',
      );
    }
    if (height > AppConstants.maxDimension) {
      return ValidationResult.invalid(
        'Yükseklik ${AppConstants.maxDimension.toInt()} mm\'den küçük olmalıdır',
      );
    }
    if (depth > AppConstants.maxDimension) {
      return ValidationResult.invalid(
        'Derinlik ${AppConstants.maxDimension.toInt()} mm\'den küçük olmalıdır',
      );
    }

    return const ValidationResult.valid();
  }

  /// Raf adedi validasyonu
  ValidationResult validateShelfCount(int shelfCount) {
    if (shelfCount < AppConstants.minShelfCount) {
      return ValidationResult.invalid(
        'Raf adedi ${AppConstants.minShelfCount} veya daha fazla olmalıdır',
      );
    }
    if (shelfCount > AppConstants.maxShelfCount) {
      return ValidationResult.invalid(
        'Raf adedi en fazla ${AppConstants.maxShelfCount} olabilir',
      );
    }
    return const ValidationResult.valid();
  }

  /// Seviye 2: Yapısal fizibilite kontrolleri
  ValidationResult validateStructural({
    required double width,
    required double height,
    required double depth,
    required int shelfCount,
  }) {
    // W > 2T + 100 (yan paneller için yeterli genişlik)
    final minWidth = (2 * thickness) + AppConstants.minWidthMargin;
    if (width <= minWidth) {
      return ValidationResult.invalid(
        'Genişlik yetersiz',
        'Minimum genişlik: ${minWidth.toInt()} mm olmalıdır',
      );
    }

    // D > T + 50 (derinlik için minimum)
    final minDepth = thickness + AppConstants.minDepthMargin;
    if (depth <= minDepth) {
      return ValidationResult.invalid(
        'Derinlik yetersiz',
        'Minimum derinlik: ${minDepth.toInt()} mm olmalıdır',
      );
    }

    // H > (top + bottom + shelves)*T + (spaces)*Spacing
    // Top, Bottom ve Ara raflar toplamı
    final totalPanels = shelfCount + 2;
    // Boşluk sayısı panel sayısından 1 eksiktir
    final totalSpaces = totalPanels - 1;
    
    final minHeight = (totalPanels * thickness) + (totalSpaces * AppConstants.minShelfSpacing);
    if (height < minHeight) {
      return ValidationResult.invalid(
        'Yükseklik yetersiz',
        'Minimum yükseklik: ${minHeight.toInt()} mm olmalıdır (${shelfCount} ara raf için)',
      );
    }

    return const ValidationResult.valid();
  }

  /// Seviye 3: Üretim fizibilitesi kontrolleri
  ValidationResult validateProduction({
    required double width,
    required double height,
    required double depth,
  }) {
    // İç panel ölçüleri (W - 2T)
    final innerWidth = width - (2 * thickness);

    // İç paneller pozitif olmalı
    if (innerWidth <= 0) {
      return ValidationResult.invalid(
        'İç genişlik negatif olamaz',
        'Genişlik en az ${(2 * thickness + 1).toInt()} mm olmalıdır',
      );
    }

    // Yan panel kontrolü (D × H)
    if (depth > plate.width || height > plate.height) {
      // Grain yönü nedeniyle döndürme yok, doğrudan kontrol
      if (depth > plate.width && depth > plate.height) {
        return ValidationResult.invalid(
          'Yan panel plaka boyutunu aşıyor',
          'Derinlik ${plate.width.toInt()} mm\'den küçük olmalıdır',
        );
      }
      if (height > plate.height && height > plate.width) {
        return ValidationResult.invalid(
          'Yan panel plaka boyutunu aşıyor',
          'Yükseklik ${plate.height.toInt()} mm\'den küçük olmalıdır',
        );
      }
    }

    // Üst/Alt/Raf panel kontrolü (innerWidth × D)
    // Grain normalleştirmeden sonra uzun kenar width olur
    final panelWidth = innerWidth > depth ? innerWidth : depth;
    final panelHeight = innerWidth > depth ? depth : innerWidth;

    if (panelWidth > plate.width) {
      return ValidationResult.invalid(
        'Panel genişliği plaka boyutunu aşıyor',
        'İç genişlik veya derinlik ${plate.width.toInt()} mm\'den küçük olmalıdır',
      );
    }
    if (panelHeight > plate.height) {
      return ValidationResult.invalid(
        'Panel yüksekliği plaka boyutunu aşıyor',
        'İç genişlik veya derinlik ${plate.height.toInt()} mm\'den küçük olmalıdır',
      );
    }

    return const ValidationResult.valid();
  }
}

/// Tekil alan validasyonları (form için)
class FieldValidators {
  static String? validatePositiveNumber(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName zorunludur';
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Geçerli bir sayı giriniz';
    }
    if (number <= 0) {
      return '$fieldName 0\'dan büyük olmalıdır';
    }
    if (number > AppConstants.maxDimension) {
      return '$fieldName en fazla ${AppConstants.maxDimension.toInt()} mm olabilir';
    }
    return null;
  }

  static String? validateShelfCount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Raf adedi zorunludur';
    }
    final number = int.tryParse(value);
    if (number == null) {
      return 'Geçerli bir tam sayı giriniz';
    }
    if (number < AppConstants.minShelfCount) {
      return 'Raf adedi ${AppConstants.minShelfCount} veya daha fazla olmalıdır';
    }
    if (number > AppConstants.maxShelfCount) {
      return 'Raf adedi en fazla ${AppConstants.maxShelfCount} olabilir';
    }
    return null;
  }

  static String? validateThickness(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Opsiyonel, varsayılan kullanılır
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Geçerli bir sayı giriniz';
    }
    if (number <= 0) {
      return 'Kalınlık 0\'dan büyük olmalıdır';
    }
    if (number > 100) {
      return 'Kalınlık en fazla 100 mm olabilir';
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Opsiyonel, varsayılan kullanılır
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Geçerli bir sayı giriniz';
    }
    if (number <= 0) {
      return 'Fiyat 0\'dan büyük olmalıdır';
    }
    return null;
  }

  static String? validateSawKerf(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Opsiyonel, varsayılan kullanılır
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Geçerli bir sayı giriniz';
    }
    if (number < 0) {
      return 'Kesim payı 0 veya daha büyük olmalıdır';
    }
    if (number > 20) {
      return 'Kesim payı en fazla 20 mm olabilir';
    }
    return null;
  }
}
