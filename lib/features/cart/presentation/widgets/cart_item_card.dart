import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/cropped_image.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/quantity_stepper.dart';
import '../../domain/cart_models.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.line,
    required this.onQty,
    required this.onRemove,
  });

  final CartLine line;
  final ValueChanged<int> onQty;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      soft: true,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox.square(
              dimension: 72,
              child: line.crop != null
                  ? CroppedImage(line.image, crop: line.crop!, cacheWidth: 600)
                  : Image.asset(line.image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: AppSpacing.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        line.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.h4,
                      ),
                    ),
                    PressableScale(
                      onTap: onRemove,
                      scale: 0.85,
                      semanticLabel: 'Remove ${line.name}',
                      builder: (_, _) => const Padding(
                        padding: EdgeInsets.all(4),
                        child: AppSvg(AppAssets.trash, width: 20, height: 20),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  runSpacing: 6,
                  children: [
                    Text(
                      Formatters.bhdTrim(line.total),
                      style: AppTypography.label.copyWith(
                        color: AppColors.orange,
                      ),
                    ),
                    QuantityStepper(value: line.qty, onChanged: onQty),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
