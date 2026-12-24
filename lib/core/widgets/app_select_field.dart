import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimens.dart';
import '../constants/app_durations.dart';
import '../theme/app_typography.dart';
import 'pressable_scale.dart';

/// Tap-to-open field (dropdown / date picker trigger) that matches [AppTextField].
class AppSelectField extends StatelessWidget {
  const AppSelectField({
    super.key,
    required this.label,
    required this.placeholder,
    required this.trailing,
    required this.onTap,
    this.value,
    this.errorText,
    this.isOpen = false,
  });

  final String label;
  final String placeholder;
  final String? value;
  final Widget trailing;
  final VoidCallback onTap;
  final String? errorText;
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null;
    final borderColor = hasError
        ? AppColors.error
        : isOpen
        ? AppColors.orange
        : AppColors.fieldBorder;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.input.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.s),
        PressableScale(
          onTap: onTap,
          scale: 0.99,
          semanticLabel: '$label, ${value ?? placeholder}',
          builder: (_, _) => AnimatedContainer(
            duration: AppDurations.fast,
            height: AppSizes.controlLg,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
            decoration: BoxDecoration(
              color: AppColors.fieldFill,
              borderRadius: BorderRadius.circular(AppRadius.field),
              border: Border.all(
                color: borderColor,
                width: hasError || isOpen ? 1.5 : 1,
              ),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadowField,
                  offset: Offset(0, 3),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value ?? placeholder,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.input.copyWith(
                      color: value == null
                          ? AppColors.textSecondary.withValues(alpha: 0.6)
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
                AnimatedRotation(
                  turns: isOpen ? 0.5 : 0,
                  duration: AppDurations.fast,
                  child: trailing,
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: AppDurations.fast,
          alignment: Alignment.topLeft,
          child: hasError
              ? Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    errorText!,
                    style: AppTypography.caption.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}
