import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_svg.dart';
import 'illustration_layers.dart';

/// Hero illustration. Scales down to fit the available space (never overflows)
/// and is isolated in its own repaint boundary.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Two people enjoying coffee',
      child: RepaintBoundary(
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: IllustrationLayer.stageWidth,
            height: IllustrationLayer.stageHeight,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                for (final l in onboardingIllustrationLayers)
                  Positioned.fromRect(
                    rect: l.rect,
                    child: AppSvg(l.asset, fit: BoxFit.fill),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
