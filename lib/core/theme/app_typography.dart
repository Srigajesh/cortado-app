import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// Type scale — Lemon Milk (primary) + Open Sans (secondary). Use via `AppTypography.*` or `Theme.of(context).textTheme`.
abstract final class AppTypography {
  static const String family = 'OpenSans';

  /// Primary face (Lemon Milk): headlines, prices, buttons, titles.
  /// Open Sans is the secondary face for body copy.
  static const String displayFamily = 'LemonMilk';

  static TextStyle _s(double size, double height, FontWeight w, Color c) =>
      TextStyle(
        fontFamily: family,
        fontSize: size,
        height: height / size,
        fontWeight: w,
        color: c,
        letterSpacing: 0,
      );

  static TextStyle _d(
    double size,
    double height,
    FontWeight w,
    Color c, [
    double spacing = 0,
  ]) => TextStyle(
    fontFamily: displayFamily,
    fontSize: size,
    height: height / size,
    fontWeight: w,
    color: c,
    letterSpacing: spacing,
  );

  /// Hero headline (onboarding overlay). Pass UPPERCASE.
  static final TextStyle displayXL = _d(
    36,
    38,
    FontWeight.w700,
    AppColors.white,
    0.4,
  );

  static final TextStyle h1 = _d(
    22,
    30,
    FontWeight.w500,
    AppColors.textPrimary,
    0.2,
  );
  static final TextStyle h2 = _d(
    19,
    28,
    FontWeight.w500,
    AppColors.textPrimary,
    0.2,
  );
  static final TextStyle bodyLarge = _s(
    16,
    22,
    FontWeight.w400,
    AppColors.textSecondary,
  );
  static final TextStyle input = _s(
    16,
    22,
    FontWeight.w400,
    AppColors.textPrimary,
  );
  static final TextStyle bodyDefault = _s(
    14,
    20,
    FontWeight.w400,
    AppColors.textSecondary,
  );
  static final TextStyle bodyMedium = _s(
    15,
    20,
    FontWeight.w400,
    AppColors.textBody,
  );
  static final TextStyle button = _d(
    13,
    20,
    FontWeight.w500,
    AppColors.white,
    0.6,
  );
  static final TextStyle buttonSocial = _s(
    15,
    20,
    FontWeight.w600,
    AppColors.textDark,
  );
  static final TextStyle link = _s(14, 19, FontWeight.w600, AppColors.orange);
  static final TextStyle h3Bold = _d(
    17,
    24,
    FontWeight.w700,
    AppColors.white,
    0.2,
  );
  static final TextStyle label = _s(
    14,
    20,
    FontWeight.w600,
    AppColors.textPrimary,
  );
  static final TextStyle labelBold = _s(
    14,
    20,
    FontWeight.w700,
    AppColors.textPrimary,
  );
  static final TextStyle body13 = _s(13, 18, FontWeight.w600, AppColors.white);
  static final TextStyle nav = _s(
    10,
    14,
    FontWeight.w600,
    AppColors.textSecondary,
  );

  static final TextStyle display16 = _d(
    13,
    20,
    FontWeight.w700,
    AppColors.textPrimary,
    0.8,
  );
  static final TextStyle display18 = _d(
    15,
    22,
    FontWeight.w700,
    AppColors.textPrimary,
    0.8,
  );
  static final TextStyle h2Semi20 = _d(
    15,
    22,
    FontWeight.w500,
    AppColors.textPrimary,
    0.3,
  );
  static final TextStyle h4 = _d(
    13,
    20,
    FontWeight.w500,
    AppColors.textPrimary,
    0.2,
  );
  static final TextStyle priceLarge = _d(
    17,
    24,
    FontWeight.w700,
    AppColors.textPrimary,
    0.2,
  );
  static final TextStyle labelSmall = _s(
    12,
    16,
    FontWeight.w600,
    AppColors.textPrimary,
  );
  static final TextStyle caption = _s(
    12,
    16,
    FontWeight.w400,
    AppColors.textSecondary,
  );

  static TextTheme get textTheme => TextTheme(
    headlineLarge: h1,
    headlineMedium: h2,
    bodyLarge: bodyLarge,
    bodyMedium: bodyDefault,
    bodySmall: caption,
    labelLarge: button,
  );
}
