import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/cropped_image.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../domain/product.dart';

class ReorderCard extends StatelessWidget {
  const ReorderCard({super.key, required this.item, required this.onReorder});
  final ReorderItem item;
  final VoidCallback onReorder;

  static const double _imageWidth = 88;
  static const double _imageHeight = 82;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.white, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            offset: Offset(0, 6),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              width: _imageWidth,
              height: _imageHeight,
              child: ColoredBox(
                color: const Color(0xFFF8F3EB),
                child: CroppedImage(
                  item.image,
                  crop: item.crop,
                  cacheWidth: 400,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelBold.copyWith(
                    fontSize: 16,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption,
                ),
                const SizedBox(height: 6),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 6,
                  children: [
                    Text(
                      '${item.total.toStringAsFixed(3)} BHD',
                      style: AppTypography.labelBold,
                    ),
                    PressableScale(
                      onTap: onReorder,
                      semanticLabel: '${AppStrings.reorder} ${item.name}',
                      builder: (_, _) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: AppColors.buttonBorder),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x4DB05433),
                              offset: Offset(0, 8),
                              blurRadius: 20,
                              spreadRadius: -2,
                            ),
                          ],
                        ),
                        child: Text(
                          AppStrings.reorder,
                          style: AppTypography.caption.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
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
