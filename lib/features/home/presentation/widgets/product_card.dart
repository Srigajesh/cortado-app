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
    this.fluid = false,
  });
  final Product product;
  final VoidCallback onAdd;

  /// Grid mode: width/height come from the parent (2-up grid rows) instead of
  /// the fixed carousel size.
  final bool fluid;

  static const double width = 170;
  static const double height = 258;

  @override
  Widget build(BuildContext context) {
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
                            child: _PricePill(Formatters.bhd(product.price)),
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

class _PricePill extends StatelessWidget {
  const _PricePill(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        gradient: AppColors.greenPillGradient,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x2E1A3326),
            offset: Offset(0, 3),
            blurRadius: 8,
          ),
        ],
      ),
      child: Text(
        text,
        style: AppTypography.labelBold.copyWith(color: AppColors.white),
      ),
    );
  }
}
