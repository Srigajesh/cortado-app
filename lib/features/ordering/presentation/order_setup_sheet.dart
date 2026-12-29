import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../branches/application/branches_controller.dart';
import '../../branches/data/cafe_repository.dart';
import '../../branches/domain/cafe.dart';
import '../../cart/application/cart_controller.dart';
import '../../cart/domain/cart_models.dart';
import '../application/order_setup_controller.dart';

const _icons = {
  OrderType.takeAway: Icons.shopping_bag_outlined,
  OrderType.dineIn: Icons.restaurant_outlined,
  OrderType.carPickup: Icons.directions_car_outlined,
  OrderType.delivery: Icons.delivery_dining_outlined,
};

/// Order type + café picker. Resolves once the customer confirms.
Future<bool> showOrderSetup(BuildContext context) async {
  final ok = await AppBottomSheet.show<bool>(
    context,
    title: AppStrings.orderSetupTitle,
    child: const _OrderSetup(),
  );
  return ok ?? false;
}

class _OrderSetup extends ConsumerStatefulWidget {
  const _OrderSetup();

  @override
  ConsumerState<_OrderSetup> createState() => _OrderSetupState();
}

class _OrderSetupState extends ConsumerState<_OrderSetup> {
  late OrderType _type = ref.read(cartProvider).orderType;
  late Cafe _cafe = ref.read(selectedCafeProvider);

  void _pickType(OrderType t) {
    setState(() {
      _type = t;
      // Keep the café valid for the chosen type.
      if (!_cafe.supports(t.service)) {
        final alt = ref.read(cafesProvider).where((c) => c.supports(t.service));
        if (alt.isNotEmpty) _cafe = alt.first;
      }
    });
  }

  void _confirm() {
    ref.read(cartProvider.notifier).setOrderType(_type);
    ref.read(selectedCafeProvider.notifier).select(_cafe);
    ref.read(orderSetupDoneProvider.notifier).markDone();
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final cafes = ref.watch(cafesProvider);
    return Flexible(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Label(AppStrings.howToOrder),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: AppSpacing.m,
              crossAxisSpacing: AppSpacing.m,
              childAspectRatio: 1.7,
              children: [
                for (final t in OrderType.values)
                  _TypeTile(
                    type: t,
                    selected: t == _type,
                    onTap: () => _pickType(t),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            _Label(AppStrings.pickCafe),
            for (final c in cafes)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.s),
                child: _CafeTile(
                  cafe: c,
                  type: _type,
                  selected: c.id == _cafe.id,
                  onTap: () => setState(() => _cafe = c),
                ),
              ),
            const SizedBox(height: AppSpacing.m),
            AppButton(label: AppStrings.confirm, onPressed: _confirm),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.s, bottom: AppSpacing.m),
    child: Text(text, style: AppTypography.labelBold),
  );
}

class _TypeTile extends StatelessWidget {
  const _TypeTile({
    required this.type,
    required this.selected,
    required this.onTap,
  });
  final OrderType type;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.97,
      semanticLabel: type.label,
      builder: (_, _) => AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? AppColors.green : AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.green : AppColors.border,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              _icons[type],
              size: 24,
              color: selected ? AppColors.white : AppColors.orange,
            ),
            Text(
              type.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelBold.copyWith(
                color: selected ? AppColors.white : AppColors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CafeTile extends StatelessWidget {
  const _CafeTile({
    required this.cafe,
    required this.type,
    required this.selected,
    required this.onTap,
  });
  final Cafe cafe;
  final OrderType type;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ok = cafe.supports(type.service);
    return Opacity(
      opacity: ok ? 1 : 0.5,
      child: PressableScale(
        onTap: ok ? onTap : null,
        scale: 0.98,
        semanticLabel: cafe.name,
        builder: (_, _) => AppCard(
          soft: true,
          borderColor: selected && ok ? AppColors.orange : AppColors.white,
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  cafe.image,
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                  cacheWidth: 200,
                ),
              ),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cafe.branchLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.labelBold,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      ok
                          ? cafe.address
                          : AppStrings.notAvailableFor(type.label),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.caption,
                    ),
                  ],
                ),
              ),
              if (selected && ok)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.orange,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
