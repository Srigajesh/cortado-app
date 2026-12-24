import 'package:material_ui/material_ui.dart';

/// Elevation tokens. Each level layers a tight contact shadow with a wide,
/// soft ambient one (tinted with the brand green/orange, never pure black) so
/// surfaces look lifted rather than outlined.
abstract final class AppShadows {
  /// Inputs and small controls.
  static const List<BoxShadow> field = [
    BoxShadow(color: Color(0x0A1A3326), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x0D1A3326), offset: Offset(0, 4), blurRadius: 10),
  ];

  /// Compact cards, chips, OTP cells.
  static const List<BoxShadow> cardSm = [
    BoxShadow(color: Color(0x0F1A3326), offset: Offset(0, 1), blurRadius: 3),
    BoxShadow(color: Color(0x141A3326), offset: Offset(0, 6), blurRadius: 14),
  ];

  /// Content cards (products, orders, summaries).
  static const List<BoxShadow> card = [
    BoxShadow(color: Color(0x0F1A3326), offset: Offset(0, 1), blurRadius: 3),
    BoxShadow(
      color: Color(0x141A3326),
      offset: Offset(0, 8),
      blurRadius: 20,
      spreadRadius: -2,
    ),
    BoxShadow(color: Color(0x0A1A3326), offset: Offset(0, 20), blurRadius: 36),
  ];

  /// Primary (orange) buttons and FABs — a tinted glow underneath.
  static const List<BoxShadow> accent = [
    BoxShadow(color: Color(0x33B05433), offset: Offset(0, 2), blurRadius: 4),
    BoxShadow(
      color: Color(0x4DB05433),
      offset: Offset(0, 10),
      blurRadius: 20,
      spreadRadius: -4,
    ),
  ];

  /// Bottom sheets and docked bars (shadow cast upwards).
  static const List<BoxShadow> sheetTop = [
    BoxShadow(color: Color(0x0F1A3326), offset: Offset(0, -1), blurRadius: 3),
    BoxShadow(color: Color(0x1A1A3326), offset: Offset(0, -10), blurRadius: 28),
  ];

  /// Tinted shadow for coloured surfaces such as the green payment cards.
  static List<BoxShadow> tinted(Color c, {double strength = 1}) => [
    BoxShadow(
      color: c.withValues(alpha: 0.30 * strength),
      offset: const Offset(0, 10),
      blurRadius: 20,
      spreadRadius: -4,
    ),
    BoxShadow(
      color: c.withValues(alpha: 0.18 * strength),
      offset: const Offset(0, 2),
      blurRadius: 4,
    ),
  ];
}
