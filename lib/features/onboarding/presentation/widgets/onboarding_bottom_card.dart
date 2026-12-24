import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/pressable_scale.dart';
import 'value_prop_row.dart';

class OnboardingBottomCard extends StatelessWidget {
  const OnboardingBottomCard({
    super.key,
    required this.onGetStarted,
    required this.onSignIn,
  });

  final VoidCallback onGetStarted;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.sheetTop,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowSheet,
            offset: Offset(0, -8),
            blurRadius: 24,
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.xxl,
          AppSpacing.xl,
          28 + bottomInset * 0.5,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.onboardingHeadline,
              textAlign: TextAlign.center,
              style: AppTypography.h2,
            ),
            const SizedBox(height: AppSpacing.xl - 4),
            Column(
              children: [
                for (final (i, t) in AppStrings.onboardingValueProps.indexed)
                  FadeSlideIn(
                    delay: AppDurations.stagger * (i + 1),
                    offset: const Offset(-0.06, 0),
                    child: Padding(
                      padding: EdgeInsets.only(top: i == 0 ? 0 : AppSpacing.m),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: ValuePropRow(t),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl - 4),
            AppButton(
              label: AppStrings.getStarted,
              onPressed: onGetStarted,
              trailing: const AppSvg(
                AppAssets.chevronRight,
                width: AppSizes.icon,
                height: AppSizes.icon,
              ),
            ),
            const SizedBox(height: AppSpacing.xl - 4),
            PressableScale(
              onTap: onSignIn,
              scale: 0.96,
              semanticLabel: AppStrings.signInLink,
              builder: (_, _) => Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${AppStrings.alreadyHaveAccount} ',
                        style: AppTypography.bodyDefault,
                      ),
                      TextSpan(
                        text: AppStrings.signInLink,
                        style: AppTypography.link,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
