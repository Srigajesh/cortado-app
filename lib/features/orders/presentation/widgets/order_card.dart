import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_outline_button.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../domain/order.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
    required this.onTrack,
    required this.onCancel,
    required this.onRate,
    required this.onReorder,
  });

  final Order order;
  final VoidCallback onTrack, onCancel, onRate, onReorder;

  (String, Color, String) get _status => switch (order.status) {
    OrderStatus.pending => (
      AppStrings.statusPending,
      const Color(0xFF34657F),
      AppAssets.dotPending,
    ),
    OrderStatus.completed => (
      AppStrings.statusCompleted,
      const Color(0xFF5C7F71),
      AppAssets.dotCompleted,
    ),
    OrderStatus.cancelled => (
      AppStrings.statusCancelled,
      AppColors.orange,
      AppAssets.dotCancelled,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final (label, color, dot) = _status;
    final pending = order.status == OrderStatus.pending;
    return AppCard(
      soft: true,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Coffee', style: AppTypography.labelSmall),
                  const SizedBox(width: 10),
                  AppSvg(dot, width: 8, height: 8),
                  const SizedBox(width: 4),
                  Text(
                    label,
                    style: AppTypography.labelSmall.copyWith(color: color),
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(AppAssets.coin, width: 16, height: 16),
                  const SizedBox(width: 4),
                  Text(
                    AppStrings.pointsLabel(order.points),
                    style: AppTypography.labelSmall,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  AppAssets.orderCafe,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  cacheWidth: 256,
                ),
              ),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.cafeName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.h4,
                    ),
                    Text(
                      order.id,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      Formatters.bhdTrim(order.total),
                      style: AppTypography.label.copyWith(
                        color: AppColors.orange,
                      ),
                    ),
                    Text(
                      '${Formatters.orderDate(order.placedAt)} · ${AppStrings.itemsLabel(order.itemCount)}',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          Row(
            children: [
              Expanded(
                child: pending
                    ? AppOutlineButton(
                        label: AppStrings.trackOrder,
                        onPressed: onTrack,
                      )
                    : AppOutlineButton(
                        label: AppStrings.rate,
                        onPressed: onRate,
                      ),
              ),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: pending
                    ? AppOutlineButton(
                        label: AppStrings.cancel,
                        onPressed: onCancel,
                      )
                    : AppButton(
                        label: AppStrings.reorderCaps,
                        compact: true,
                        onPressed: onReorder,
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
