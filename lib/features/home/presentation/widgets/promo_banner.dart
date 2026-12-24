import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/cropped_image.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../application/home_controller.dart';

class PromoBanner extends ConsumerWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final left =
        ref.watch(promoCountdownProvider).value ??
        const Duration(minutes: 4, seconds: 34);
    return Container(
      height: 168,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment(-0.55, -1),
          end: Alignment(0.55, 1),
          colors: [Color(0xFFE58A57), Color(0xFFA34A29)],
          stops: [0, 0.714],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x4DB05433),
            offset: Offset(0, 10),
            blurRadius: 24,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 22,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${AppStrings.promoTitle1}\n${AppStrings.promoTitle2}',
                  style: AppTypography.h3Bold,
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0x33FFFFFF),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.glassBorder),
                  ),
                  child: Text(
                    AppStrings.endsIn(Formatters.hhmmss(left)),
                    style: AppTypography.caption.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                PressableScale(
                  onTap: () => AppSnackbar.show(context, AppStrings.comingSoon),
                  builder: (_, _) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      AppStrings.orderNow,
                      style: AppTypography.body13.copyWith(
                        color: AppColors.orange,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 8,
            top: 52,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                SizedBox(
                  width: 62,
                  height: 90,
                  child: CroppedImage(
                    AppAssets.cupHot,
                    crop: ImageCrop(
                      width: 627.96,
                      height: 286.2,
                      left: -265.59,
                      top: -119.94,
                    ),
                  ),
                ),
                SizedBox(
                  width: 82,
                  height: 115,
                  child: CroppedImage(
                    AppAssets.cupCold,
                    crop: ImageCrop(
                      width: 586.49,
                      height: 235.94,
                      left: -223.9,
                      top: -67.54,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
