import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimens.dart';
import '../constants/app_durations.dart';
import '../theme/app_typography.dart';
import 'app_loader.dart';
import 'pressable_scale.dart';

/// Primary pill button (orange gradient). Pressed = 15% black overlay,
/// disabled = 30% orange over sand, [isLoading] swaps the label for a loader.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailing,
    this.isLoading = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? trailing;
  final bool isLoading;

  /// 40px height with 14px label (inline / card actions).
  final bool compact;

  bool get _enabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null && !isLoading;
    return PressableScale(
      onTap: _enabled ? onPressed : null,
      semanticLabel: label,
      builder: (context, pressed) {
        return AnimatedContainer(
          duration: AppDurations.fast,
          width: double.infinity,
          height: compact ? 40 : AppSizes.controlLg,
          decoration: BoxDecoration(
            gradient: disabled ? null : AppColors.primaryGradient,
            color: disabled
                ? Color.alphaBlend(
                    AppColors.orange.withValues(alpha: 0.3),
                    AppColors.sand,
                  )
                : null,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: AppColors.buttonBorder),
            boxShadow: disabled
                ? const []
                : const [
                    BoxShadow(
                      color: AppColors.shadowButton,
                      offset: Offset(0, 8),
                      blurRadius: 10,
                    ),
                  ],
          ),
          foregroundDecoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            color: pressed ? const Color(0x26000000) : null,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: compact ? AppSpacing.m : AppSpacing.xl,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Inset top highlight (1.5px)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 3,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.buttonHighlight, Color(0x00FFFFFF)],
                      ),
                    ),
                  ),
                ),
                AnimatedSwitcher(
                  duration: AppDurations.fast,
                  child: isLoading
                      ? const AppLoader(key: ValueKey('loader'))
                      : Row(
                          key: const ValueKey('label'),
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: compact
                                    ? AppTypography.button.copyWith(
                                        fontSize: 14,
                                        height: 20 / 14,
                                      )
                                    : AppTypography.button,
                              ),
                            ),
                            if (trailing != null) ...[
                              const SizedBox(width: AppSpacing.s),
                              trailing!,
                            ],
                          ],
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
