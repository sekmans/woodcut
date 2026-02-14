enum TvUnitStyle {
  modernConsole, // Yerden ayaklı
  floating,      // Duvara asılı
  retro,         // Lükens ayaklı
}

extension TvUnitStyleExtension on TvUnitStyle {
  String get label {
    switch (this) {
      case TvUnitStyle.modernConsole: return 'Modern Konsol';
      case TvUnitStyle.floating: return 'Yüzer Ünite';
      case TvUnitStyle.retro: return 'Retro / Klasik';
    }
  }

  bool get hasLegs => this != TvUnitStyle.floating;
}
