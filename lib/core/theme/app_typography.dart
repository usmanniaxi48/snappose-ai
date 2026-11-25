import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Editorial typography pairings defined in DESIGN.md
/// Headings: Newsreader (Editorial Serif)
/// Body & Controls: Inter (Clean Sans-Serif)
/// Annotations: Caveat (Handwritten Script)
class AppTypography {
  // Headings & Displays (Newsreader Serif)
  static TextStyle displayLg({Color? color}) => GoogleFonts.newsreader(
        fontSize: 40,
        fontWeight: FontWeight.w400,
        height: 48 / 40,
        color: color,
      );

  static TextStyle displayMobile({
    Color? color,
    FontWeight fontWeight = FontWeight.w400,
  }) =>
      GoogleFonts.newsreader(
        fontSize: 32,
        fontWeight: fontWeight,
        height: 40 / 32,
        color: color,
      );

  static TextStyle displayMobileAccent({Color? color}) =>
      displayMobile(color: color, fontWeight: FontWeight.w600);

  static TextStyle headlineLg({Color? color}) => GoogleFonts.newsreader(
        fontSize: 28,
        fontWeight: FontWeight.w400,
        height: 36 / 28,
        letterSpacing: -0.28,
        color: color,
      );

  static TextStyle headlineMd({Color? color}) => GoogleFonts.newsreader(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        height: 30 / 22,
        letterSpacing: -0.22,
        color: color,
      );

  static TextStyle headlineSm({Color? color}) => GoogleFonts.newsreader(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 24 / 18,
        color: color,
      );

  // Body & Control Styles (Inter Sans-Serif)
  static TextStyle titleMd({Color? color}) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 24 / 16,
        color: color,
      );

  static TextStyle bodyLg({Color? color}) => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: color,
      );

  static TextStyle bodyMd({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 20 / 14,
        color: color,
      );

  static TextStyle bodySm({Color? color}) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 16 / 12,
        letterSpacing: 0.12,
        color: color,
      );

  static TextStyle labelLg({Color? color}) => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 20 / 14,
        letterSpacing: 0.14,
        color: color,
      );

  static TextStyle labelMd({Color? color}) => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        height: 18 / 13,
        letterSpacing: 0.26,
        color: color,
      );

  static TextStyle labelSm({Color? color}) => GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        height: 14 / 11,
        letterSpacing: 0.44,
        color: color,
      );

  // Annotations & Live Directorial Hints (Caveat)
  static TextStyle annotation({Color? color}) => GoogleFonts.caveat(
        fontSize: 18,
        fontWeight: FontWeight.w500,
        height: 22 / 18,
        color: color,
      );

  static TextStyle annotationMd({Color? color}) => GoogleFonts.caveat(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        height: 24 / 20,
        color: color,
      );
}
