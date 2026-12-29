import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../branches/application/branches_controller.dart';
import '../../cart/application/cart_controller.dart';
import 'order_setup_sheet.dart';

/// Pill showing "Take Away · Seef Branch ▾"; tap opens the setup sheet.
class OrderContextBar extends ConsumerWidget {
  const OrderContextBar({super.key, this.onDark = false});
  final bool onDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = ref.watch(cartProvider.select((c) => c.orderType));
    final cafe = ref.watch(selectedCafeProvider);
    final fg = onDark ? AppColors.white : AppColors.green;
    return PressableScale(
      onTap: () => showOrderSetup(context),
      scale: 0.98,
      semanticLabel: 'Change order type and café',
      builder: (_, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: onDark ? AppColors.glass16 : AppColors.white,
          borderRadius: BorderRadius.circular(AppRadius.pill),
          border: Border.all(
            color: onDark ? AppColors.glassBorder : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.storefront_outlined, size: 18, color: fg),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                '${type.label} · ${cafe.branchLabel}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.labelBold.copyWith(color: fg),
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: fg),
          ],
        ),
      ),
    );
  }
}
