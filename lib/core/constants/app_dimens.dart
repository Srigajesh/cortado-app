import 'package:material_ui/material_ui.dart';

/// Spacing scale (design tokens `spacing-*`).
abstract final class AppSpacing {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double huge = 48;
}

/// Corner radii (design tokens `radius-*`).
abstract final class AppRadius {
  static const double field = 16;
  static const double social = 26;
  static const double extraLarge = 24;
  static const double pill = 999;

  static const BorderRadius sheetTop = BorderRadius.vertical(
    top: Radius.circular(extraLarge),
  );
}

/// Fixed component sizes (design tokens `size-*`).
abstract final class AppSizes {
  static const double controlLg = 56;
  static const double controlMd = 52;
  static const double icon = 24;
  static const double iconSm = 22;
  static const double socialIcon = 20;
  static const double borderWidth = 1;
  static const double maxContentWidth = 480;
}
