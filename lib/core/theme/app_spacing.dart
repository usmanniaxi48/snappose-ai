import 'package:flutter/material.dart';

/// 8-pt Grid Spacing and Corner Radii defined in DESIGN.md
class AppSpacing {
  // 8-pt Grid Spacing Tokens
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 40.0;

  // Viewport Insets & Margins
  static const double screenMargin = 16.0;
  static const double screenMarginTablet = 32.0;
  static const double gutter = 16.0;
  static const double minTouchTarget = 48.0;

  // Splash Component Dimensions
  static const double splashLogoSize = 72.0;

  // Border Radii Values
  static const double radiusSm = 4.0;
  static const double radiusMd = 8.0;
  static const double radiusInput = 12.0;
  static const double radiusCard = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusFull = 9999.0;

  // Pre-configured BorderRadius Objects
  static final BorderRadius roundedSm = BorderRadius.circular(radiusSm);
  static final BorderRadius roundedMd = BorderRadius.circular(radiusMd);
  static final BorderRadius roundedInput = BorderRadius.circular(radiusInput);
  static final BorderRadius roundedCard = BorderRadius.circular(radiusCard);
  static final BorderRadius roundedXl = BorderRadius.circular(radiusXl);
  static final BorderRadius roundedPill = BorderRadius.circular(radiusFull);
}
