import 'package:material_ui/material_ui.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_durations.dart';
import '../theme/app_typography.dart';
import 'app_svg.dart';
import 'pressable_scale.dart';

/// − 1 + stepper. Decrease is disabled at [min].
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 99,
  });

  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Btn(
          AppAssets.minusSmall,
          'Decrease',
          value > min ? () => onChanged(value - 1) : null,
        ),
        SizedBox(
          width: 36,
          child: AnimatedSwitcher(
            duration: AppDurations.fast,
            transitionBuilder: (c, a) => ScaleTransition(
              scale: a,
              child: FadeTransition(opacity: a, child: c),
            ),
            child: Text(
              '$value',
              key: ValueKey(value),
              textAlign: TextAlign.center,
              style: AppTypography.label,
            ),
          ),
        ),
        _Btn(
          AppAssets.plusSmall,
          'Increase',
          value < max ? () => onChanged(value + 1) : null,
        ),
      ],
    );
  }
}

class _Btn extends StatelessWidget {
  const _Btn(this.icon, this.label, this.onTap);
  final String icon, label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.85,
      semanticLabel: label,
      builder: (_, _) => Opacity(
        opacity: onTap == null ? 0.35 : 1,
        child: Container(
          width: 24,
          height: 24,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.orange),
          ),
          child: AppSvg(icon, width: 16, height: 16),
        ),
      ),
    );
  }
}
