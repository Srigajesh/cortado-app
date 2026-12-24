import 'package:material_ui/material_ui.dart';

/// Central colour palette. Never hardcode colours in screens/widgets.
abstract final class AppColors {
  // Brand
  static const Color green = Color(0xFF284734);
  static const Color orange = Color(0xFFB15533);
  static const Color orangeLight = Color(0xFFE27B4B);
  static const Color orangeTint = Color(0xFFFBDCCB);

  // Surfaces
  static const Color sand = Color(0xFFF3F2EF);
  static const Color ivory = Color(0xFFFAF9F6);
  static const Color white = Color(0xFFFFFFFF);
  static const Color fieldFill = Color(0xEBFFFFFF);

  // Text
  static const Color textPrimary = green;
  static const Color textBody = Color(0xFF3A3B3D);
  static const Color textSecondary = Color(0xFF6D6E71);
  static const Color textDark = Color(0xFF1E1E1E);

  // Strokes
  static const Color divider = Color(0xFFEBE9E5);
  static const Color border = Color(0xFFDCD5CA);
  static const Color fieldBorder = Color(0xE6DCD5CA);
  static const Color buttonBorder = Color(0x47FFFFFF);
  static const Color buttonHighlight = Color(0x66FFFFFF);

  // Shadows
  static const Color shadowButton = Color(0x61B05433);
  static const Color shadowSheet = Color(0x14000000);
  static const Color shadowField = Color(0x0D1A3326);
  static const Color shadowSoft = Color(0x0F000000);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [orangeLight, orange],
  );

  // Focus / extras
  static const Color focus = Color(0xFFE07E3C);
  static const Color greenLight = Color(0xFF3A6650);
  static const Color otpShadow = Color(0x1459331A);
  static const Color cardShadow = Color(0x121A3326);
  static const Color navSurface = Color(0xD1FFFFFF);
  static const Color navBorder = Color(0xB3FFFFFF);
  static const Color navShadow = Color(0x1F1A3326);
  static const Color cardFill = Color(0xE0FFFFFF);
  static const Color stickyFill = Color(0xD1FFFFFF);
  static const Color addressOnGreen = Color(0xD9FCD8C3);
  static const Color iconMuted = Color(0xFF6D6E71);

  // Glass (on green header)
  static const Color glass16 = Color(0x29FFFFFF);
  static const Color glass14 = Color(0x24FFFFFF);
  static const Color glass08 = Color(0x14FFFFFF);
  static const Color glassBorder = Color(0x66FFFFFF);
  static const Color glassBorderStrong = Color(0x59FFFFFF);
  static const Color glassBorderSoft = Color(0x33FFFFFF);
  static const Color segmentTrack = Color(0x12284734);
  static const Color segmentBorder = Color(0xCCFFFFFF);

  static const LinearGradient greenPillGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [greenLight, green],
  );

  // Feedback
  static const Color error = Color(0xFFB3261E);
}
