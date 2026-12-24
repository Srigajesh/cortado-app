import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_dialog.dart';
import '../../../core/widgets/app_header_scaffold.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_svg.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../core/widgets/sticky_action_bar.dart';
import '../../cart/application/cart_controller.dart';
import '../../shell/application/shell_controller.dart';
import '../application/orders_controller.dart';
import '../domain/order.dart';
import 'widgets/order_card.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  Future<void> _cancel(BuildContext context, WidgetRef ref, Order o) async {
    final ok = await AppDialog.confirm(
      context,
      title: AppStrings.cancelOrderTitle,
      message: AppStrings.cancelOrderBody,
      confirmLabel: AppStrings.cancelOrderYes,
      cancelLabel: AppStrings.keepOrder,
      destructive: true,
    );
    if (!ok || !context.mounted) return;
    ref.read(ordersProvider.notifier).cancel(o.id);
    AppSnackbar.show(context, AppStrings.orderCancelled);
  }

  void _reorder(BuildContext context, WidgetRef ref, Order o) {
    final cart = ref.read(cartProvider.notifier);
    for (final l in o.lines) {
      cart.addLine(l);
    }
    ref.read(shellIndexProvider.notifier).select(ShellTab.cart);
    context.go(AppRoutes.home);
    AppSnackbar.show(context, AppStrings.itemsAddedToCart);
  }

  void _goHome(BuildContext context, WidgetRef ref) {
    ref.read(shellIndexProvider.notifier).select(ShellTab.home);
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(ordersProvider);
    return AppHeaderScaffold(
      title: AppStrings.myOrders,
      bottom: orders.isEmpty
          ? StickyActionBar(
              child: AppButton(
                label: AppStrings.orderNowButton,
                onPressed: () => _goHome(context, ref),
              ),
            )
          : null,
      body: orders.isEmpty
          ? const EmptyState(
              illustration: _OrdersIllustration(),
              title: AppStrings.noOrders,
              subtitle: AppStrings.emptySubtitle,
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.l),
              itemCount: orders.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.m),
              itemBuilder: (_, i) {
                final o = orders[i];
                return FadeSlideIn(
                  key: ValueKey(o.id),
                  child: OrderCard(
                    order: o,
                    onTrack: () =>
                        AppSnackbar.show(context, AppStrings.comingSoon),
                    onRate: () =>
                        AppSnackbar.show(context, AppStrings.comingSoon),
                    onCancel: () => _cancel(context, ref, o),
                    onReorder: () => _reorder(context, ref, o),
                  ),
                );
              },
            ),
    );
  }
}

class _OrdersIllustration extends StatelessWidget {
  const _OrdersIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 185,
      height: 250,
      child: Stack(
        children: [
          const Positioned(
            left: 0,
            top: 0,
            width: 124.5,
            height: 250,
            child: AppSvg(AppAssets.ordersEmptyA, fit: BoxFit.fill),
          ),
          const Positioned(
            left: 108.83,
            top: 6.89,
            width: 76.66,
            height: 243.1,
            child: AppSvg(AppAssets.ordersEmptyB, fit: BoxFit.fill),
          ),
          Positioned(
            left: 56,
            top: 134,
            width: 53,
            height: 56,
            child: Opacity(
              opacity: 0.4,
              child: Image.asset(
                AppAssets.ordersEmptyLogo,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
