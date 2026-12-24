import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../application/home_controller.dart';
import '../../domain/product.dart';

/// Segmented pill with a sliding selection indicator.
class HomeTabs extends ConsumerWidget {
  const HomeTabs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(homeTabProvider);
    final select = ref.read(homeTabProvider.notifier).select;
    final selected = tab == HomeTab.popular ? 0 : 1;

    Widget label(String text, HomeTab t, int i) => Expanded(
      child: PressableScale(
        onTap: () => select(t),
        scale: 0.98,
        haptic: false,
        semanticLabel: text,
        builder: (_, _) => SizedBox(
          height: 44,
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: AppDurations.fast,
              style: AppTypography.labelBold.copyWith(
                color: selected == i ? AppColors.orange : AppColors.textPrimary,
              ),
              child: Text(text),
            ),
          ),
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.segmentTrack,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.segmentBorder),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedAlign(
              duration: AppDurations.normal,
              curve: AppCurves.emphasized,
              alignment: selected == 0
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.fieldFill,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: AppColors.fieldBorder),
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: [
              label(AppStrings.popularNow, HomeTab.popular, 0),
              label(AppStrings.quickReorder, HomeTab.quickReorder, 1),
            ],
          ),
        ],
      ),
    );
  }
}
