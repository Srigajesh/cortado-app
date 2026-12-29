import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_svg.dart';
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
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox.square(
              dimension: 72,
              child: Image.asset(
                line.image,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                cacheWidth: 300,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.m),
          Expanded(
            child: SizedBox(
              height: 72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                line.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.h4,
                              ),
                              if (line.options.isNotEmpty)
                                Text(
                                  line.options,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.caption,
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s),
                      PressableScale(
                        onTap: onRemove,
                        scale: 0.85,
                        semanticLabel: 'Remove ${line.name}',
                        builder: (_, _) => const SizedBox.square(
                          dimension: 24,
                          child: Center(
                            child: AppSvg(
                              AppAssets.trash,
                              width: 20,
                              height: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            Formatters.bhdTrim(line.total),
                            style: AppTypography.label.copyWith(
                              color: AppColors.orange,
                            ),
                          ),
                        ),
                      ),
                      QuantityStepper(value: line.qty, onChanged: onQty),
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
