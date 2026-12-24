import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// Shared screen background: sand surface with the 6% ivory overlay layer.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.sand,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: AppColors.ivory.withValues(alpha: 0.06)),
          child,
        ],
      ),
    );
  }
}
