import 'package:material_ui/material_ui.dart';

/// Animation durations and curves shared across the app.
abstract final class AppDurations {
  static const Duration instant = Duration(milliseconds: 90);
  static const Duration fast = Duration(milliseconds: 160);
  static const Duration normal = Duration(milliseconds: 280);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration page = Duration(milliseconds: 380);
  static const Duration splash = Duration(milliseconds: 2400);
  static const Duration stagger = Duration(milliseconds: 90);
}

abstract final class AppCurves {
  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeOutQuart;
  static const Curve bounce = Curves.easeOutBack;
}
