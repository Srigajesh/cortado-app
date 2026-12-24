import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/constants/app_shadows.dart';

/// White welcome sheet: title, one-line pitch, CTA and sign-in link.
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
        boxShadow: AppShadows.sheetTop,
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.xl,
          28,
          AppSpacing.xl,
          24 + bottomInset * 0.5,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.onboardingTitle,
              textAlign: TextAlign.center,
              style: AppTypography.h2.copyWith(fontSize: 28, height: 1.2),
            ),
            const SizedBox(height: AppSpacing.s),
            Text(
              AppStrings.onboardingHeadline,
              textAlign: TextAlign.center,
              style: AppTypography.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: AppStrings.getStarted,
              onPressed: onGetStarted,
              trailing: const AppSvg(
                AppAssets.chevronRight,
                width: AppSizes.icon,
                height: AppSizes.icon,
              ),
            ),
            const SizedBox(height: AppSpacing.l),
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
