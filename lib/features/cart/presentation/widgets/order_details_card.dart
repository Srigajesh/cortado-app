import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_svg.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../details/application/details_controller.dart';
import '../../domain/cart_models.dart';

/// Route of the details screen for an order type.
String detailsRouteFor(OrderType t) => switch (t) {
  OrderType.delivery => AppRoutes.deliveryDetails,
  OrderType.takeAway => AppRoutes.pickupDetails,
  OrderType.carPickup => AppRoutes.carDetails,
  OrderType.dineIn => AppRoutes.dineInDetails,
};

/// Cart row summarising the details for the chosen order type; tap to edit.
class OrderDetailsCard extends ConsumerWidget {
  const OrderDetailsCard({super.key, required this.type});
  final OrderType type;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(orderDetailsProvider);
    final addr = ref.watch(addressBookProvider);
    final garage = ref.watch(garageProvider);
    final address = addr.items
        .where((a) => a.id == addr.selectedId)
        .firstOrNull;
    final car = garage.items
        .where((c) => c.id == garage.selectedId)
        .firstOrNull;

    final (title, summary, missing) = switch (type) {
      OrderType.delivery => (
        'Delivery details',
        address == null
            ? 'Add a delivery address'
            : '${address.label} · ${address.area} · ${d.slot}',
        address == null,
      ),
      OrderType.takeAway => (
        'Pickup details',
        'Pickup ${d.slot}${d.collector.isEmpty ? '' : ' · ${d.collector}'}',
        false,
      ),
      OrderType.carPickup => (
        'Car pickup details',
        car == null
            ? 'Add your car'
            : '${car.title} · ${car.plate} · ${d.slot}',
        car == null,
      ),
      OrderType.dineIn => (
        'Dine-in details',
        '${d.guests} guest${d.guests == 1 ? '' : 's'} · ${d.indoor ? 'Indoor' : 'Outdoor'} · ${d.slot}',
        false,
      ),
    };

    return PressableScale(
      onTap: () => context.push(detailsRouteFor(type)),
      scale: 0.98,
      semanticLabel: title,
      builder: (_, _) => AppCard(
        soft: true,
        borderColor: missing ? AppColors.orange : AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(
              missing ? Icons.error_outline_rounded : Icons.edit_note_rounded,
              color: AppColors.orange,
              size: 24,
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.h4),
                  const SizedBox(height: 2),
                  Text(
                    summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.copyWith(
                      color: missing
                          ? AppColors.orange
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s),
            const AppSvg(AppAssets.listChevron, width: 20, height: 20),
          ],
        ),
      ),
    );
  }
}
