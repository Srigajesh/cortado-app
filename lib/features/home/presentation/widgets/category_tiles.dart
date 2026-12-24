import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/cropped_image.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/product.dart';

/// Bakery / Cold / Hot tiles on the green header band. [selected] gets the
/// stronger glass fill.
class CategoryTiles extends StatelessWidget {
  const CategoryTiles({super.key, required this.onSelect, this.selected});
  final ValueChanged<ProductCategory> onSelect;
  final ProductCategory? selected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _CategoryTile(
            label: AppStrings.catBakery,
            selected: selected == ProductCategory.sweets,
            onTap: () => onSelect(ProductCategory.sweets),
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
            selected: selected == ProductCategory.cold,
            onTap: () => onSelect(ProductCategory.cold),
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
            selected: selected == ProductCategory.hot,
            onTap: () => onSelect(ProductCategory.hot),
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
    required this.selected,
    required this.onTap,
    required this.child,
    required this.inset,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;
  final EdgeInsets inset;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      semanticLabel: label,
      builder: (_, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.glass14 : AppColors.glass08,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected
                ? AppColors.glassBorderStrong
                : AppColors.glassBorderSoft,
          ),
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
