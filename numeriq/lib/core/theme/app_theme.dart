import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'tokens.dart';

class AppTheme {
  static ThemeData build({
    required bool highContrast,
    required bool dyslexiaFont,
    required double textScale,
  }) {
    final base = dyslexiaFont
        ? GoogleFonts.lexendTextTheme()
        : GoogleFonts.nunitoSansTextTheme();
    final display = dyslexiaFont
        ? GoogleFonts.lexend
        : GoogleFonts.fraunces;

    final scheme = ColorScheme(
      brightness: Brightness.light,
      primary: highContrast ? NqColors.ink : NqColors.teal,
      onPrimary: Colors.white,
      secondary: NqColors.coral,
      onSecondary: Colors.white,
      error: NqColors.danger,
      onError: Colors.white,
      surface: highContrast ? Colors.white : NqColors.surface,
      onSurface: NqColors.ink,
      tertiary: NqColors.statusStrong,
      onTertiary: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: highContrast ? Colors.white : NqColors.surface,
      textTheme: base.apply(
        bodyColor: NqColors.ink,
        displayColor: NqColors.ink,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: NqColors.ink,
        titleTextStyle: display(
          fontSize: 20 * textScale,
          fontWeight: FontWeight.w700,
          color: NqColors.ink,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: NqColors.teal,
          foregroundColor: Colors.white,
          minimumSize: const Size(48, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.nunitoSans(
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: NqColors.tealDark,
          minimumSize: const Size(48, 48),
          side: const BorderSide(color: NqColors.teal, width: 1.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: NqColors.sand,
        labelStyle: GoogleFonts.nunitoSans(fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: NqColors.card,
        indicatorColor: NqColors.sand,
        labelTextStyle: WidgetStatePropertyAll(
          GoogleFonts.nunitoSans(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
