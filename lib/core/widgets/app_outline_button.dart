import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../theme/app_typography.dart';
import 'pressable_scale.dart';

/// 40px outlined secondary button (dark green label on white).
class AppOutlineButton extends StatelessWidget {
  const AppOutlineButton({
    super.key,
    required this.label,
    required this.onPressed,
  });
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onPressed,
      semanticLabel: label,
      builder: (_, pressed) => AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        height: 40,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: pressed ? AppColors.sand : AppColors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.green),
        ),
        child: Text(label, style: AppTypography.label),
      ),
    );
  }
}
