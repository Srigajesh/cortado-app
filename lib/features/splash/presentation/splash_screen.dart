import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_background.dart';
import '../../../core/widgets/app_svg.dart';
import '../application/splash_controller.dart';

class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  // Logo geometry from the design (201.37 x 62.56).
  static const double _w = 201.372,
      _topH = 30.599,
      _subW = 179.274,
      _subH = 18.481;
  static const double _subDx = 11.05, _subDy = 44.08;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashReadyProvider, (_, next) {
      if (next.hasValue) context.go(AppRoutes.onboarding);
    });

    return Scaffold(
      body: AppBackground(
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: AppDurations.slow * 2,
            curve: AppCurves.standard,
            builder: (_, t, child) => Opacity(
              opacity: t,
              child: Transform.scale(scale: 0.92 + 0.08 * t, child: child),
            ),
            child: Semantics(
              label: 'Cortado Roasters',
              child: const SizedBox(
                width: _w,
                height: _subDy + _subH,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      width: _w,
                      height: _topH,
                      child: AppSvg(AppAssets.logoCortado, fit: BoxFit.fill),
                    ),
                    Positioned(
                      left: _subDx,
                      top: _subDy,
                      width: _subW,
                      height: _subH,
                      child: AppSvg(AppAssets.logoRoasters, fit: BoxFit.fill),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
