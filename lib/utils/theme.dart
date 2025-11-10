import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SleepTheme {
  const SleepTheme._();

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF5C6BC0),
      brightness: Brightness.light,
      primary: const Color(0xFF5C6BC0),
      secondary: const Color(0xFF8E99F3),
      surface: const Color(0xFFF5F7FB),
    );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: GoogleFonts.poppinsTextTheme(),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      chipTheme: ChipThemeData(
        backgroundColor:
            colorScheme.secondary.withAlpha((255 * 0.1).round()),
        selectedColor: colorScheme.secondary,
        labelStyle: TextStyle(
          color: colorScheme.onSecondaryContainer,
        ),
      ),
    );
  }

  static ThemeData dark() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF3949AB),
      brightness: Brightness.dark,
      primary: const Color(0xFF8C9EFF),
      secondary: const Color(0xFF5C6BC0),
      surface: const Color(0xFF11172B),
    );

    return ThemeData(
      colorScheme: colorScheme,
      useMaterial3: true,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData(brightness: Brightness.dark).textTheme,
      ),
      cardTheme: CardThemeData(
        color: const Color(0xFF1B253F),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colorScheme.secondaryContainer
            .withAlpha((255 * 0.2).round()),
        selectedColor: colorScheme.secondary,
        labelStyle: TextStyle(
          color: colorScheme.onSecondaryContainer,
        ),
      ),
    );
  }
}

