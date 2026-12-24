import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/fade_slide_in.dart';
import 'widgets/onboarding_bottom_card.dart';

/// Full-bleed photo with a bold headline on the sky and a white welcome sheet.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void toSignIn() => context.push(AppRoutes.signIn);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Slow settle-in zoom on the hero photo.
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 1.08, end: 1),
                  duration: AppDurations.slow * 3,
                  curve: Curves.easeOutCubic,
                  builder: (_, scale, child) =>
                      Transform.scale(scale: scale, child: child),
                  child: Image.asset(
                    AppAssets.onboardingHero,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    cacheWidth: 1000,
                  ),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.center,
                      colors: [Color(0x33000000), Color(0x00000000)],
                    ),
                  ),
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                    child: FadeSlideIn(
                      duration: AppDurations.slow,
                      child: const _Headline(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          FadeSlideIn(
            delay: AppDurations.fast,
            duration: AppDurations.slow,
            offset: const Offset(0, 0.25),
            child: OnboardingBottomCard(
              onGetStarted: toSignIn,
              onSignIn: toSignIn,
            ),
          ),
        ],
      ),
    );
  }
}

class _Headline extends StatelessWidget {
  const _Headline();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFFBDCCB),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.bolt_rounded, size: 14, color: AppColors.orange),
              SizedBox(width: 4),
              Text(
                AppStrings.onboardingBadge,
                style: TextStyle(
                  fontFamily: 'OpenSans',
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                  color: AppColors.green,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            AppStrings.onboardingOverlay,
            textAlign: TextAlign.center,
            style: AppTypography.displayXL.copyWith(
              shadows: const [
                Shadow(
                  color: Color(0x40000000),
                  blurRadius: 16,
                  offset: Offset(0, 4),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
