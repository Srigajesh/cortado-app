import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/constants/app_shadows.dart';

/// Floating bottom bar: four destinations around a centre Order action.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.index,
    required this.onSelected,
    required this.onOrder,
    this.cartCount = 0,
  });

  final int index;
  final ValueChanged<int> onSelected;
  final VoidCallback onOrder;
  final int cartCount;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.paddingOf(context).bottom;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.navSurface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: AppColors.navBorder),
        boxShadow: AppShadows.sheetTop,
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: inset * 0.6),
        child: SizedBox(
          height: 84,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _NavItem(
                  AppAssets.navHome,
                  AppStrings.navHome,
                  index == 0,
                  () => onSelected(0),
                ),
                _NavItem(
                  AppAssets.navBranches,
                  AppStrings.navBranches,
                  index == 1,
                  () => onSelected(1),
                ),
                _OrderFab(onTap: onOrder),
                _NavItem(
                  AppAssets.navCart,
                  AppStrings.navCart,
                  index == 2,
                  () => onSelected(2),
                  badge: cartCount,
                ),
                _NavItem(
                  AppAssets.navProfile,
                  AppStrings.navProfile,
                  index == 3,
                  () => onSelected(3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem(
    this.icon,
    this.label,
    this.active,
    this.onTap, {
    this.badge = 0,
  });
  final String icon, label;
  final bool active;
  final VoidCallback onTap;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.orange : AppColors.iconMuted;
    return PressableScale(
      onTap: onTap,
      scale: 0.92,
      semanticLabel: label,
      builder: (_, _) => SizedBox(
        width: 56,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedContainer(
                  duration: AppDurations.normal,
                  curve: AppCurves.standard,
                  width: active ? 52 : 40,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: active
                        ? const Color(0x1FB15533)
                        : const Color(0x00B15533),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  // Selected icon pops up with a small bounce and lifts 2px.
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: active ? 1 : 0),
                    duration: AppDurations.slow,
                    curve: active ? Curves.elasticOut : Curves.easeOut,
                    builder: (_, t, _) => Transform.translate(
                      offset: Offset(0, -2 * t),
                      child: Transform.scale(
                        scale: 1 + 0.18 * t,
                        child: AppSvg(
                          icon,
                          width: 24,
                          height: 24,
                          color: Color.lerp(
                            AppColors.iconMuted,
                            AppColors.orange,
                            t.clamp(0, 1),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (badge > 0)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      constraints: const BoxConstraints(minWidth: 16),
                      height: 16,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.orange,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$badge',
                        style: AppTypography.nav.copyWith(
                          color: AppColors.white,
                          fontSize: 10,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            AnimatedDefaultTextStyle(
              duration: AppDurations.fast,
              style: AppTypography.nav.copyWith(color: color),
              child: FittedBox(fit: BoxFit.scaleDown, child: Text(label)),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderFab extends StatelessWidget {
  const _OrderFab({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.9,
      semanticLabel: 'Order',
      builder: (_, _) => Container(
        width: 52,
        height: 52,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.primaryGradient,
          boxShadow: AppShadows.accent,
        ),
        child: const AppSvg(AppAssets.navOrder, width: 28, height: 28),
      ),
    );
  }
}
