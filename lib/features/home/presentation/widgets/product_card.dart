import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/product.dart';
import '../../../../core/constants/app_shadows.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onAdd,
    this.onTap,
    this.fluid = false,
  });
  final Product product;
  final VoidCallback onAdd;

  /// Opens the product detail screen.
  final VoidCallback? onTap;

  /// Grid mode: width/height come from the parent (2-up grid rows) instead of
  /// the fixed carousel size.
  final bool fluid;

  static const double width = 170;
  static const double height = 258;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.98,
      semanticLabel: product.name,
      builder: (_, _) => _body(),
    );
  }

  Widget _body() {
    return Container(
      width: fluid ? null : width,
      height: fluid ? null : height,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.white, width: 1.5),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: SizedBox(
              height: 140,
              width: double.infinity,
              child: ColoredBox(
                color: AppColors.divider,
                child: Image.asset(
                  product.image,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  cacheWidth: 600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        maxLines: fluid ? 2 : 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.label,
                      ),
                      if (product.subtitle.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          product.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.caption,
                        ),
                      ],
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: _Price(product.price),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      PressableScale(
                        onTap: onAdd,
                        scale: 0.88,
                        semanticLabel: 'Add ${product.name}',
                        builder: (_, _) => Container(
                          width: 32,
                          height: 32,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: AppColors.orange,
                            shape: BoxShape.circle,
                          ),
                          child: const AppSvg(
                            AppAssets.plus,
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Price as text, not a pill: the orange add button stays the one strong
/// call-to-action, while the amount is still the boldest thing in the card.
class _Price extends StatelessWidget {
  const _Price(this.value);
  final double value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'BHD ',
            style: AppTypography.labelSmall.copyWith(
              fontSize: 11,
              color: AppColors.textSecondary,
            ),
          ),
          TextSpan(
            text: Formatters.number(value),
            style: AppTypography.priceLarge.copyWith(
              fontSize: 17,
              color: AppColors.green,
            ),
          ),
        ],
      ),
      maxLines: 1,
    );
  }
}
