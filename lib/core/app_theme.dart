import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color darkBase = Color(0xFF0A0A0A);
  static const Color glassBase = Color(0x1A666666);
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color electricCyan = Color(0xFF00F2FF);
  static const Color cyberLime = Color(0xFFADFF2F);
  static const Color textBody = Colors.white70;
  static const Color textHeader = Colors.white;

  // Glassmorphism Constants
  static const double blurSigma = 15.0;
  static const double borderRadius = 20.0;
  static const double borderWidth = 1.0;

  static ThemeData get lightTheme => _theme(Brightness.light);
  static ThemeData get darkTheme => _theme(Brightness.dark);

  static ThemeData _theme(Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: Colors.transparent, // Allow for fixed background art
      primaryColor: electricCyan,
      colorScheme: ColorScheme.fromSeed(
        seedColor: electricCyan,
        brightness: brightness,
        primary: electricCyan,
        secondary: cyberLime,
        surface: darkBase,
        onSurface: textHeader,
      ),
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        displayLarge: GoogleFonts.outfit(
          fontWeight: FontWeight.bold,
          color: textHeader,
          letterSpacing: 4,
        ),
        displayMedium: GoogleFonts.outfit(
          fontWeight: FontWeight.w700,
          color: textHeader,
          letterSpacing: 2,
        ),
        displaySmall: GoogleFonts.outfit(
          fontWeight: FontWeight.w600,
          color: textHeader,
          letterSpacing: 2,
        ),
        headlineMedium: GoogleFonts.outfit(
          fontWeight: FontWeight.w600,
          color: textHeader,
          letterSpacing: 1.5,
        ),
        bodyLarge: GoogleFonts.poppins(
          color: textBody,
        ),
        bodyMedium: GoogleFonts.poppins(
          color: textBody,
        ),
      ),
      useMaterial3: true,
    );
  }

  static Decoration glassDecoration({
    Color? color,
    double? radius,
    bool showBorder = true,
  }) {
    return ShapeDecoration(
      color: color ?? glassBase,
      shape: BeveledRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(radius ?? 32),
          bottomRight: Radius.circular(radius ?? 32),
        ),
        side: showBorder
            ? const BorderSide(color: glassBorder, width: borderWidth)
            : BorderSide.none,
      ),
    );
  }
}
