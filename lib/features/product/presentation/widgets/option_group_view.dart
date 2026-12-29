import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/product_options.dart';

/// A titled wrap of selectable pills for one [OptionGroup].
class OptionGroupView extends StatelessWidget {
  const OptionGroupView({
    super.key,
    required this.group,
    required this.picked,
    required this.onToggle,
  });

  final OptionGroup group;
  final Set<String> picked;
  final ValueChanged<ProductOption> onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(group.title, style: AppTypography.h4),
            if (group.multi) ...[
              const SizedBox(width: AppSpacing.s),
              Text('Optional', style: AppTypography.caption),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.m),
        Wrap(
          spacing: AppSpacing.s,
          runSpacing: AppSpacing.s,
          children: [
            for (final o in group.options)
              _Pill(
                option: o,
                selected: picked.contains(o.label),
                onTap: () => onToggle(o),
              ),
          ],
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.option,
    required this.selected,
    required this.onTap,
  });
  final ProductOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = option.delta > 0
        ? '${option.label}  +${Formatters.number(option.delta)}'
        : option.label;
    return PressableScale(
      onTap: onTap,
      scale: 0.96,
      semanticLabel: option.label,
      builder: (_, _) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.green : AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: selected ? AppColors.green : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.labelBold.copyWith(
            color: selected ? AppColors.white : AppColors.green,
          ),
        ),
      ),
    );
  }
}
