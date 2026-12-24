import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/cropped_image.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../branches/application/branches_controller.dart';
import '../../application/home_controller.dart';

/// Green header band: branch, tier, notifications, search + pickup, categories.
class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.l, 6, AppSpacing.l, 22),
          child: Column(
            children: const [
              _BranchRow(),
              SizedBox(height: 14),
              _SearchRow(),
              SizedBox(height: 14),
              _CategoryTiles(),
            ],
          ),
        ),
      ),
    );
  }
}

class _BranchRow extends ConsumerWidget {
  const _BranchRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cafe = ref.watch(selectedCafeProvider);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cafe.branchLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.h3Bold.copyWith(height: 1.2),
              ),
              const SizedBox(height: 2),
              Text(
                cafe.address,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.caption.copyWith(
                  color: AppColors.addressOnGreen,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.m),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.glass16,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: Text(
            AppStrings.tierBronze,
            style: AppTypography.caption.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.m),
        PressableScale(
          semanticLabel: 'Notifications',
          onTap: () => AppSnackbar.show(context, AppStrings.comingSoon),
          builder: (_, _) => Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.glass16,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: const AppSvg(AppAssets.bell, width: 20, height: 20),
          ),
        ),
      ],
    );
  }
}

class _SearchRow extends ConsumerWidget {
  const _SearchRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        const Expanded(child: _SearchField()),
        const SizedBox(width: 10),
        const _PickupToggle(),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            offset: Offset(0, 6),
            blurRadius: 7,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              textInputAction: TextInputAction.search,
              cursorColor: AppColors.orange,
              style: AppTypography.input,
              onSubmitted: (_) =>
                  AppSnackbar.show(context, AppStrings.comingSoon),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: AppStrings.findYourCup,
                hintStyle: AppTypography.input.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.m),
          const AppSvg(AppAssets.search, width: 20, height: 20),
          const SizedBox(width: AppSpacing.m),
          Container(width: 1, height: 20, color: AppColors.border),
          const SizedBox(width: AppSpacing.m),
          PressableScale(
            semanticLabel: 'Voice search',
            onTap: () => AppSnackbar.show(context, AppStrings.comingSoon),
            builder: (_, _) =>
                const AppSvg(AppAssets.mic, width: 20, height: 20),
          ),
        ],
      ),
    );
  }
}

class _PickupToggle extends ConsumerWidget {
  const _PickupToggle();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(pickupProvider);
    return PressableScale(
      onTap: ref.read(pickupProvider.notifier).toggle,
      semanticLabel: AppStrings.pickup,
      builder: (_, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: const Color(0xF2FFFFFF),
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              offset: Offset(0, 6),
              blurRadius: 14,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.pickup,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              width: 30,
              height: 14,
              padding: const EdgeInsets.all(2),
              alignment: on ? Alignment.centerRight : Alignment.centerLeft,
              decoration: BoxDecoration(
                color: on ? AppColors.orange : AppColors.border,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryTiles extends StatelessWidget {
  const _CategoryTiles();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _CategoryTile(
            label: AppStrings.catBakery,
            fill: AppColors.glass14,
            border: AppColors.glassBorderStrong,
            inset: const EdgeInsets.fromLTRB(9.6, 14.8, 9.6, 14.8),
            child: Image.asset(
              AppAssets.catBakery,
              fit: BoxFit.contain,
              alignment: Alignment.bottomCenter,
              cacheWidth: 160,
              excludeFromSemantics: true,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _CategoryTile(
            label: AppStrings.catCold,
            fill: AppColors.glass08,
            border: AppColors.glassBorderSoft,
            inset: const EdgeInsets.fromLTRB(15.48, 9.6, 15.48, 9.6),
            child: const CroppedImage(
              AppAssets.cupCold,
              crop: ImageCrop(
                width: 586.49,
                height: 235.94,
                left: -223.9,
                top: -67.54,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _CategoryTile(
            label: AppStrings.catHot,
            fill: AppColors.glass08,
            border: AppColors.glassBorderSoft,
            inset: const EdgeInsets.fromLTRB(16.16, 9.6, 16.16, 9.6),
            child: const CroppedImage(
              AppAssets.cupHot,
              crop: ImageCrop(
                width: 627.96,
                height: 286.2,
                left: -265.59,
                top: -119.94,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.label,
    required this.fill,
    required this.border,
    required this.child,
    required this.inset,
  });

  final String label;
  final Color fill, border;
  final Widget child;
  final EdgeInsets inset;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: () =>
          AppSnackbar.show(context, '$label · ${AppStrings.comingSoon}'),
      semanticLabel: label,
      builder: (_, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: border),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60.8,
              height: 60.8,
              decoration: BoxDecoration(
                color: const Color(0x0AFFFFFF),
                borderRadius: BorderRadius.circular(22.4),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A59331A),
                    offset: Offset(0, 3.2),
                    blurRadius: 9.6,
                  ),
                ],
              ),
              child: Padding(padding: inset, child: child),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.body13,
            ),
          ],
        ),
      ),
    );
  }
}
