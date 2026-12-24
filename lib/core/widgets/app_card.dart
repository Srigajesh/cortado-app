import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_shadows.dart';

/// Frosted white card used across list/summary surfaces.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 28,
    this.borderColor = AppColors.white,
    this.soft = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color borderColor;

  /// Larger, softer shadow (list cards) vs. the tighter product-card shadow.
  final bool soft;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: soft ? AppShadows.card : AppShadows.cardSm,
      ),
      child: child,
    );
    return onTap == null ? card : GestureDetector(onTap: onTap, child: card);
  }
}
