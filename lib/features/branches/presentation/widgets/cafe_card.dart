import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/cafe.dart';

class CafeCard extends StatelessWidget {
  const CafeCard({
    super.key,
    required this.cafe,
    required this.selected,
    required this.favourite,
    required this.onTap,
    required this.onFavourite,
  });

  final Cafe cafe;
  final bool selected, favourite;
  final VoidCallback onTap, onFavourite;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: cafe.name,
      builder: (_, _) => AppCard(
        soft: true,
        padding: const EdgeInsets.all(12),
        borderColor: selected ? AppColors.orange : AppColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SizedBox(
                    height: 140,
                    width: double.infinity,
                    child: Image.asset(
                      cafe.image,
                      fit: BoxFit.cover,
                      cacheWidth: 900,
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: PressableScale(
                    onTap: onFavourite,
                    scale: 0.85,
                    semanticLabel: 'Favourite',
                    builder: (_, _) => AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: favourite ? AppColors.orange : AppColors.glass16,
                        border: Border.all(color: AppColors.glassBorder),
                      ),
                      child: const AppSvg(
                        AppAssets.heart,
                        width: 20,
                        height: 20,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              cafe.name.toUpperCase(),
              style: AppTypography.display16.copyWith(color: AppColors.green),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const AppSvg(AppAssets.phoneSmall, width: 16, height: 16),
                const SizedBox(width: 6),
                Text(cafe.phone, style: AppTypography.caption),
              ],
            ),
            const SizedBox(height: AppSpacing.m),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in cafe.services)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5EBE8),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      s,
                      style: AppTypography.labelSmall.copyWith(
                        color: const Color(0xFF34657F),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
