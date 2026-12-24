import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimens.dart';
import '../theme/app_typography.dart';
import 'pressable_scale.dart';

/// Shared modal bottom sheet shell (handle + title + content).
abstract final class AppBottomSheet {
  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetTop),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.m,
            AppSpacing.xl,
            AppSpacing.l,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.l),
              Text(title, style: AppTypography.h2),
              const SizedBox(height: AppSpacing.s),
              child,
            ],
          ),
        ),
      ),
    );
  }

  /// Single-choice list sheet. Returns the chosen value (or null if dismissed).
  static Future<T?> pickOne<T>(
    BuildContext context, {
    required String title,
    required List<(T value, String label)> options,
    T? selected,
  }) {
    return show<T>(
      context,
      title: title,
      child: Column(
        children: [
          for (final (value, label) in options)
            OptionTile(
              label: label,
              selected: value == selected,
              onTap: () => Navigator.of(context).pop(value),
            ),
        ],
      ),
    );
  }
}

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.icon,
    this.destructive = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool selected;
  final IconData? icon;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? AppColors.error : AppColors.textPrimary;
    return PressableScale(
      onTap: onTap,
      scale: 0.99,
      builder: (_, pressed) => AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        height: 56,
        margin: const EdgeInsets.only(top: AppSpacing.xs),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.orangeTint.withValues(alpha: 0.5)
              : pressed
              ? AppColors.sand
              : null,
          borderRadius: BorderRadius.circular(AppRadius.field),
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 22, color: color),
              const SizedBox(width: AppSpacing.m),
            ],
            Expanded(
              child: Text(
                label,
                style: AppTypography.input.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_rounded,
                color: AppColors.orange,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }
}
