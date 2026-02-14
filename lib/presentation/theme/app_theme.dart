import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Industrial/Cyber Dark Renk Paleti - HTML Referansına Göre Güncellenmiş
class AppColors {
  AppColors._();
  
  // Ana Renkler (HTML: Rustic Wood Theme)
  static const Color background = Color(0xFFf8f5ee);      // background-cream
  static const Color backgroundDark = Color(0xFF2a1b15);  // background-dark (Atölye modu)
  
  static const Color surface = Color(0xFFffffff);         // surface-light (Kartlar)
  static const Color surfaceDark = Color(0xFF4a362c);     // wood-card (Koyu kartlar)
  static const Color surfaceHighlight = Color(0xFF5e4539);// wood-highlight
  
  static const Color primary = Color(0xFFea580c);         // primary - Burnt Sienna (Turuncu)
  static const Color primaryLight = Color(0xFFfdba74);    // primary-light
  
  static const Color secondary = Color(0xFFfbbf24);       // accent - Amber Gold
  static const Color secondaryDark = Color(0xFFd97706);   // accent-dark
  
  // Durum Renkleri
  static const Color warning = Color(0xFFfbbf24);         // amber-400
  static const Color warningBg = Color(0xFF451a03);       // amber-950
  static const Color safetyOrange = Color(0xFFff5f1f);    // Fire alanları
  static const Color error = Color(0xFFb91c1c);           // red-700 (Daha koyu kırmızı)
  static const Color success = Color(0xFF15803d);         // green-700 (Daha koyu yeşil)
  
  // Metin Renkleri
  static const Color textMain = Color(0xFF2c1810);        // Koyu Kahve (Açık zemin için)
  static const Color textLight = Color(0xFFf8f5ee);       // Açık Krem (Koyu zemin için)
  static const Color textMuted = Color(0xFF9a8c7d);       // Soluk Kahve
  
  // Eski uyumluluk (Static const olarak tanımla)
  static const Color textPrimary = textMain; 
  static const Color textSecondary = textMuted;
  static const Color orange = primary; // Alias for backward compatibility
  
  // Kesim Diyagramı Renkleri (Ahşap Tonları)
  static const Color partA = Color(0xFFeda268); 
  static const Color partB = Color(0xFFeec584);
  static const Color partC = Color(0xFFa16e4b);
  
  // Glass Effect (Rustic)
  static const Color glassBackground = Color(0x99ffffff); // Beyaz buzlu
  static const Color glassBorder = Color(0x334a362c);     // Kahve kenarlık
  static const Color glassBackgroundDark = Color(0xCC2a1b15); // Koyu buzlu

  // Compatibility Aliases for Old Modules
  static const Color sidePanel = partA;           // Sienna
  static const Color topBottomPanel = partB;      // Dark Taupe
  static const Color shelfPanel = partC;          // Moss Green
  static const Color skirt = partC;               // Use Moss Green for skirt too
  static const Color leg = surfaceDark;           // Dark Wood
  static const Color tableTop = primary;          // Orange


}

/// Uygulama teması - Industrial/Cyber Dark (HTML Referansına Göre)
class AppTheme {
  AppTheme._();
  
  /// Manrope font ailesi
  static TextTheme get _textTheme {
    return GoogleFonts.manropeTextTheme(
      const TextTheme(
        displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
        displaySmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        headlineLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        titleLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        titleMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        titleSmall: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
        bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.textPrimary),
        bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textPrimary),
        bodySmall: TextStyle(fontSize: 12, fontWeight: FontWeight.normal, color: AppColors.textSecondary),
        labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
        labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
        labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textMuted),
      ),
    );
  }
  
  /// Rustic Wood Tema (Light Base)
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light, // Light Theme base
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light( // Light Scheme
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.error,
        onPrimary: Colors.white,
        onSecondary: AppColors.textMain,
        onSurface: AppColors.textMain,
        onError: Colors.white,
      ),
      textTheme: _textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textMain,
        titleTextStyle: GoogleFonts.manrope(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.textMain,
        ),
        iconTheme: const IconThemeData(color: AppColors.textMain),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
          elevation: 2,
          shadowColor: AppColors.primary.withAlpha(100),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withAlpha(150), // Hafif transparan beyaz
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.glassBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.glassBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: const TextStyle(color: AppColors.textMuted),
        hintStyle: const TextStyle(color: AppColors.textMuted),
      ),
      cardTheme: CardThemeData(
        elevation: 4,
        shadowColor: Colors.black.withAlpha(20),
        color: AppColors.surface, // Beyaz kart
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.glassBorder, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.glassBorder,
        thickness: 1,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textMuted,
        indicatorColor: AppColors.primary,
        labelStyle: GoogleFonts.manrope(fontWeight: FontWeight.w700),
        unselectedLabelStyle: GoogleFonts.manrope(fontWeight: FontWeight.w600),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.surfaceDark,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.primary.withAlpha(51),
        labelStyle: const TextStyle(color: AppColors.textMain),
        side: BorderSide(color: AppColors.glassBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.primary,
        inactiveTrackColor: AppColors.surfaceHighlight, // Daha açık track
        thumbColor: AppColors.secondary,
        overlayColor: AppColors.secondary.withAlpha(38),
        trackHeight: 6, // Biraz daha kalın
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12), // HTML stili büyük thumb
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
        circularTrackColor: AppColors.surfaceHighlight,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.textMuted,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textMuted,
      ),
    );
  }
  
  // Dark theme getter for compatibility (returns light Rustic theme)
  static ThemeData get darkTheme => lightTheme;
}
