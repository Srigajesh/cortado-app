import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../details/application/details_controller.dart';
import 'widgets/order_details_card.dart';
import '../../ordering/presentation/order_setup_sheet.dart';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_header_scaffold.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_svg.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../../core/widgets/sticky_action_bar.dart';
import '../../shell/application/shell_controller.dart';
import '../application/cart_controller.dart';
import '../domain/cart_models.dart';
import 'widgets/cart_item_card.dart';
import 'widgets/order_summary.dart';
import 'widgets/payment_section.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  final _promo = TextEditingController();
  final _note = TextEditingController();
  final _cvv = TextEditingController();
  String? _cvvError;

  @override
  void dispose() {
    _promo.dispose();
    _note.dispose();
    _cvv.dispose();
    super.dispose();
  }

  void _toHome() => ref.read(shellIndexProvider.notifier).select(ShellTab.home);

  void _remove(CartLine line) {
    final ctrl = ref.read(cartProvider.notifier);
    final index = ctrl.remove(line.id);
    AppSnackbar.show(
      context,
      AppStrings.removedItem(line.name),
      actionLabel: AppStrings.undo,
      onAction: () => ctrl.restore(line, index),
    );
  }

  void _applyPromo() {
    final ok = ref.read(cartProvider.notifier).applyPromo(_promo.text);
    FocusScope.of(context).unfocus();
    AppSnackbar.show(
      context,
      ok ? AppStrings.promoApplied : AppStrings.promoInvalid,
    );
    if (ok) _promo.clear();
  }

  Future<void> _pickType() async {
    await showOrderSetup(context);
  }

  void _checkout() {
    final cart = ref.read(cartProvider);
    final missing = switch (cart.orderType) {
      OrderType.delivery => ref.read(addressBookProvider).selectedId == null,
      OrderType.carPickup => ref.read(garageProvider).selectedId == null,
      _ => false,
    };
    if (missing) {
      AppSnackbar.show(
        context,
        cart.orderType == OrderType.delivery
            ? AppStrings.addressRequired
            : AppStrings.carRequired,
      );
      context.push(detailsRouteFor(cart.orderType));
      return;
    }
    if (cart.pay == PayMethod.card && _cvv.text.length != 3) {
      setState(() => _cvvError = AppStrings.cvvInvalid);
      return;
    }
    setState(() => _cvvError = null);
    _cvv.clear();
    _note.clear();
    ref.read(cartProvider.notifier).checkout();
    AppSnackbar.show(context, AppStrings.orderPlaced);
    context.push(AppRoutes.orders);
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final empty = cart.isEmpty;

    return AppHeaderScaffold(
      title: AppStrings.myCart,
      onBack: _toHome,
      bottom: StickyActionBar(
        child: empty
            ? AppButton(label: AppStrings.addItems, onPressed: _toHome)
            : Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppStrings.total, style: AppTypography.caption),
                      Text(
                        Formatters.bhdTrim(cart.total),
                        style: AppTypography.priceLarge,
                      ),
                    ],
                  ),
                  const SizedBox(width: AppSpacing.l),
                  Expanded(
                    child: AppButton(
                      label: AppStrings.proceedCheckout,
                      onPressed: _checkout,
                    ),
                  ),
                ],
              ),
      ),
      body: AnimatedSwitcher(
        duration: AppDurations.normal,
        child: empty
            ? const KeyedSubtree(key: ValueKey('empty'), child: _EmptyCart())
            : KeyedSubtree(key: const ValueKey('full'), child: _content(cart)),
      ),
    );
  }

  Widget _content(CartState cart) {
    final ctrl = ref.read(cartProvider.notifier);
    const gap = SizedBox(height: AppSpacing.xl);
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.l,
        AppSpacing.xl,
        AppSpacing.l,
        AppSpacing.xl,
      ),
      children: [
        _Section(
          AppStrings.items,
          AppCard(
            soft: true,
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final (i, l) in cart.lines.indexed) ...[
                  if (i > 0)
                    const Divider(
                      height: 1,
                      indent: 12,
                      endIndent: 12,
                      color: AppColors.divider,
                    ),
                  CartItemCard(
                    key: ValueKey(l.id),
                    line: l,
                    onQty: (q) => ctrl.setQty(l.id, q),
                    onRemove: () => _remove(l),
                  ),
                ],
              ],
            ),
          ),
        ),
        gap,
        AppTextField(
          label: AppStrings.notes,
          hint: AppStrings.notesHint,
          controller: _note,
          onChanged: ctrl.setNote,
        ),
        gap,
        _Section(
          AppStrings.orderType,
          PressableScale(
            onTap: _pickType,
            scale: 0.98,
            semanticLabel: AppStrings.orderType,
            builder: (_, _) => AppCard(
              soft: true,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  const AppSvg(AppAssets.bag, width: 24, height: 24),
                  const SizedBox(width: AppSpacing.m),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(cart.orderType.title, style: AppTypography.h4),
                        const SizedBox(height: 2),
                        Text(
                          cart.orderType.subtitle,
                          style: AppTypography.caption.copyWith(
                            color: AppColors.textSecondary,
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
          ),
        ),
        const SizedBox(height: AppSpacing.m),
        OrderDetailsCard(type: cart.orderType),
        gap,
        _PromoCard(
          controller: _promo,
          applied: cart.promoCode,
          onApply: _applyPromo,
          onClear: ctrl.clearPromo,
        ),
        gap,
        OrderSummary(cart: cart),
        gap,
        PaymentSection(cvv: _cvv, cvvError: _cvvError),
      ],
    );
  }
}

/// Section title (20/600) with a consistent 12px gap above its content.
class _Section extends StatelessWidget {
  const _Section(this.title, this.child);
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.h2Semi20),
        const SizedBox(height: AppSpacing.m),
        child,
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({
    required this.controller,
    required this.applied,
    required this.onApply,
    required this.onClear,
  });
  final TextEditingController controller;
  final String? applied;
  final VoidCallback onApply, onClear;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      soft: true,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const AppSvg(AppAssets.percent, width: 24, height: 24),
              const SizedBox(width: AppSpacing.m),
              Expanded(
                child: Text(AppStrings.promoTitle, style: AppTypography.h4),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.m),
          // One 48px pill: input on the left, Apply button inset on the right.
          AnimatedSwitcher(
            duration: AppDurations.normal,
            child: applied != null
                ? Container(
                    key: const ValueKey('applied'),
                    height: 48,
                    padding: const EdgeInsets.only(left: 16, right: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7ECEA),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          size: 20,
                          color: AppColors.green,
                        ),
                        const SizedBox(width: AppSpacing.s),
                        Expanded(
                          child: Text(
                            applied!,
                            style: AppTypography.label.copyWith(
                              color: AppColors.green,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: onClear,
                          child: Text(
                            AppStrings.remove,
                            style: AppTypography.labelSmall.copyWith(
                              color: AppColors.orange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(
                    key: const ValueKey('input'),
                    height: 48,
                    padding: const EdgeInsets.only(left: 16, right: 4),
                    decoration: BoxDecoration(
                      color: AppColors.fieldFill,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(color: AppColors.fieldBorder),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller,
                            textCapitalization: TextCapitalization.characters,
                            textInputAction: TextInputAction.done,
                            onSubmitted: (_) => onApply(),
                            style: AppTypography.bodyLarge,
                            decoration: InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              hintText: AppStrings.promoHint,
                              hintStyle: AppTypography.bodyLarge.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s),
                        SizedBox(
                          width: 88,
                          child: AppButton(
                            label: AppStrings.apply,
                            compact: true,
                            onPressed: onApply,
                          ),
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

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      illustration: _CartIllustration(),
      title: AppStrings.cartEmptyTitle,
      subtitle: AppStrings.emptySubtitle,
    );
  }
}

class _CartIllustration extends StatelessWidget {
  const _CartIllustration();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 182,
      height: 182,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            width: 112.4,
            height: 181.75,
            child: AppSvg(AppAssets.cartEmptyA, fit: BoxFit.fill),
          ),
          Positioned(
            left: 17.29,
            top: 37.16,
            width: 164.7,
            height: 144.6,
            child: AppSvg(AppAssets.cartEmptyB, fit: BoxFit.fill),
          ),
        ],
      ),
    );
  }
}
