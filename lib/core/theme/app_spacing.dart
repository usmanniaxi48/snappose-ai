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

  // Guide Walkthrough Dimensions
  static const double guideDotSize = 6.0;
  static const double guideDotGap = 3.0;
  static const double guideActiveDotWidth = 22.0;
  static const double guideTooltipIconSize = 36.0;
  static const double guideTooltipBeakSize = 14.0;
  static const double guideIconMd = 20.0;
  static const double guideShutterHaloSize = 104.0;
  static const double guideShutterOuterSize = 80.0;
  static const double guideShutterInnerSize = 64.0;
  static const double guideSaveButtonWidth = 108.0;
  static const double guideShareIconSize = 40.0;
  static const double guidePoseWidth = 180.0;
  static const double guidePoseHeight = 340.0;
  static const double guideMockPhotoHeight = 340.0;
  static const double guideMockPhotoIconSize = 72.0;
  static const double guideMockThumbnailSize = 52.0;
  static const double guideStrokeThin = 1.5;
  static const double guideStrokeRing = 3.5;
  static const double guideBlurSigma = 2.0;
  static const double guideTooltipLeftBeakOffset = 44.0;
  static const double guideHeaderTopPadding = 12.0;

  // Auth Screen Dimensions
  static const double authEmblemContainerSize = 60.0;
  static const double authEmblemLogoSize = 44.0;
  static const double authGoogleIconSize = 18.0;
  static const double authDividerThickness = 1.0;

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
