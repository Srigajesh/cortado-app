import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// Type scale (Open Sans). Use via `AppTypography.*` or `Theme.of(context).textTheme`.
abstract final class AppTypography {
  static const String family = 'OpenSans';

  static TextStyle _s(double size, double height, FontWeight w, Color c) =>
      TextStyle(
        fontFamily: family,
        fontSize: size,
        height: height / size,
        fontWeight: w,
        color: c,
        letterSpacing: 0,
      );

  static final TextStyle h1 = _s(
    28,
    32,
    FontWeight.w600,
    AppColors.textPrimary,
  );
  static final TextStyle h2 = _s(
    24,
    32,
    FontWeight.w600,
    AppColors.textPrimary,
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
  static final TextStyle button = _s(16, 22, FontWeight.w600, AppColors.white);
  static final TextStyle buttonSocial = _s(
    15,
    20,
    FontWeight.w600,
    AppColors.textDark,
  );
  static final TextStyle link = _s(14, 19, FontWeight.w600, AppColors.orange);
  static final TextStyle h3Bold = _s(22, 28, FontWeight.w700, AppColors.white);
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

  /// Display face. "Lemon Milk" is not bundled yet, so this approximates it
  /// with letter-spaced semibold Open Sans — pass UPPERCASE strings.
  static final TextStyle display16 = _s(
    16,
    24,
    FontWeight.w600,
    AppColors.textPrimary,
  ).copyWith(letterSpacing: 0.6);
  static final TextStyle display18 = _s(
    18,
    24,
    FontWeight.w600,
    AppColors.textPrimary,
  ).copyWith(letterSpacing: 0.6);
  static final TextStyle h2Semi20 = _s(
    20,
    28,
    FontWeight.w600,
    AppColors.textPrimary,
  );
  static final TextStyle h4 = _s(
    16,
    22,
    FontWeight.w600,
    AppColors.textPrimary,
  );
  static final TextStyle priceLarge = _s(
    22,
    28,
    FontWeight.w700,
    AppColors.textPrimary,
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
