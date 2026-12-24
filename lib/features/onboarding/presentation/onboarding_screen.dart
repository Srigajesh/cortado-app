import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_durations.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/fade_slide_in.dart';
import 'widgets/onboarding_bottom_card.dart';
import 'widgets/onboarding_illustration.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void toSignIn() => context.push(AppRoutes.signIn);

    return Scaffold(
      body: AppBackground(
        child: Column(
          children: [
            Expanded(
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 4,
                  ),
                  child: FadeSlideIn(
                    duration: AppDurations.slow * 1.4,
                    offset: const Offset(0, 0.05),
                    child: const Center(child: OnboardingIllustration()),
                  ),
                ),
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
      ),
    );
  }
}
