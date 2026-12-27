import 'package:flutter/material.dart';

/// Палитра vnxINFORMATICS: глубокий ночной синий фон, акцент — от
/// небесно-голубого к индиго, знак — приглашение командной строки «>_».
abstract final class Palette {
  static const bgTop = Color(0xFF0A1B3A);
  static const bgBottom = Color(0xFF030A1A);
  static const surface = Color(0x14FFFFFF);
  static const surfaceStrong = Color(0x22FFFFFF);

  /// Непрозрачный фон окон поверх экрана.
  static const dialog = Color(0xFF13285A);
  static const stroke = Color(0x26FFFFFF);
  static const accent = Color(0xFF4FC3FF);
  static const accentLight = Color(0xFFC7ECFF);
  static const accent2 = Color(0xFF7C83FF);
  static const mint = Color(0xFF3BE08C);
  static const amber = Color(0xFFFFC857);
  static const pink = Color(0xFFFF7EB6);
  static const text = Color(0xFFEAF3FF);
  static const textDim = Color(0xFF8EA6C8);
  static const error = Color(0xFFFF6B81);

  /// Цвета букв A–D как на пульте vnxAIRconnect (он общий для всей серии):
  /// игроки сверяют экран и телефон по цвету.
  static const letters = [
    Color(0xFFA98BFF),
    Color(0xFF6E8BFF),
    Color(0xFFFFC857),
    Color(0xFFFF7EB6),
  ];

  static const accentGradient = LinearGradient(
    colors: [accent, accent2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

const fontFamily = 'Manrope';

/// Manrope — вариативный шрифт: толщину задаём и весом, и осью wght, чтобы
/// она применялась на любом движке отрисовки.
TextStyle font(double size, int weight, {Color color = Palette.text}) =>
    TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: FontWeight.values[(weight ~/ 100 - 1).clamp(0, 8)],
      fontVariations: [FontVariation('wght', weight.toDouble())],
      color: color,
      height: 1.25,
    );

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: Palette.accent,
    brightness: Brightness.dark,
    primary: Palette.accent,
    surface: Palette.bgBottom,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: Palette.bgBottom,
    splashFactory: InkSparkle.splashFactory,
  );
}
