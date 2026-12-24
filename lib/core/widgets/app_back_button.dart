import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import 'app_svg.dart';
import 'pressable_scale.dart';

/// 40px white rounded back button used in screen headers.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onPressed, this.onDark = false});
  final VoidCallback? onPressed;

  /// Glass style for use on the green header band.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      semanticLabel: AppStrings.back,
      onTap: onPressed ?? () => context.canPop() ? context.pop() : null,
      builder: (_, _) => Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: onDark ? AppColors.glass16 : AppColors.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: onDark ? AppColors.glassBorder : AppColors.border,
          ),
        ),
        child: AppSvg(
          onDark ? AppAssets.chevronLeftLight : AppAssets.chevronLeft,
          width: 20,
          height: 20,
        ),
      ),
    );
  }
}
