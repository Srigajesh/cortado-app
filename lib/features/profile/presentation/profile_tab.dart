import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../details/application/details_controller.dart';
import '../../cart/data/payment_repository.dart';
import '../../ordering/application/order_setup_controller.dart';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_dialog.dart';
import '../../../core/widgets/app_header_scaffold.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/app_svg.dart';
import '../../../core/widgets/pressable_scale.dart';
import '../../auth/application/session_controller.dart';
import '../../branches/application/branches_controller.dart';
import '../../menu/application/menu_controller.dart';
import '../../cart/application/cart_controller.dart';
import '../../orders/application/orders_controller.dart';
import '../../shell/application/shell_controller.dart';
import 'widgets/profile_header_card.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  void _soon(BuildContext c) => AppSnackbar.show(c, AppStrings.comingSoon);

  /// Clears per-user state, then ends the session (router redirects).
  void _endSession(WidgetRef ref) {
    ref.read(cartProvider.notifier).clear();
    ref.read(ordersProvider.notifier).clear();
    ref.invalidate(selectedCafeProvider);
    ref.invalidate(orderSetupDoneProvider);
    ref.invalidate(addressBookProvider);
    ref.invalidate(garageProvider);
    ref.invalidate(giftCardsProvider);
    ref.invalidate(orderDetailsProvider);
    ref.invalidate(savedCardsProvider);
    ref.invalidate(favouritesProvider);
    ref.invalidate(menuCategoryProvider);
    ref.invalidate(menuQueryProvider);
    ref.invalidate(menuSortProvider);
    ref.read(shellIndexProvider.notifier).select(ShellTab.home);
    ref.read(sessionProvider.notifier).signOut();
  }

  Future<void> _logoutOrDelete(BuildContext context, WidgetRef ref) async {
    final choice = await AppBottomSheet.show<String>(
      context,
      title: AppStrings.logoutDelete,
      child: Column(
        children: [
          OptionTile(
            label: AppStrings.logOut,
            selected: false,
            onTap: () => Navigator.of(context).pop('logout'),
          ),
          OptionTile(
            label: AppStrings.deleteAccount,
            selected: false,
            onTap: () => Navigator.of(context).pop('delete'),
          ),
        ],
      ),
    );
    if (choice == null || !context.mounted) return;
    final delete = choice == 'delete';
    final ok = await AppDialog.confirm(
      context,
      title: delete ? AppStrings.deleteTitle : AppStrings.logOutTitle,
      message: delete ? AppStrings.deleteBody : null,
      confirmLabel: delete ? AppStrings.deleteAccount : AppStrings.logOut,
      destructive: delete,
    );
    if (ok) _endSession(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider);
    void soon() => _soon(context);
    return AppHeaderScaffold(
      title: AppStrings.myProfile,
      showBack: false,
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.l),
        children: [
          ProfileHeaderCard(user: user, onVerify: soon),
          const SizedBox(height: AppSpacing.l),
          _Group([
            _Item(AppAssets.plRewards, AppStrings.rewards, soon),
            _Item(
              AppAssets.plOrders,
              AppStrings.myOrders,
              () => context.push(AppRoutes.orders),
            ),
            _Item(AppAssets.plWallet, AppStrings.myWallet, soon),
            _Item(
              AppAssets.plGift,
              AppStrings.giftCards,
              () => context.push(AppRoutes.giftCards),
            ),
          ]),
          const SizedBox(height: AppSpacing.l),
          _Group([
            _Item(
              AppAssets.plAddress,
              AppStrings.manageAddress,
              () => context.push(AppRoutes.addresses),
            ),
            _Item(
              AppAssets.plCars,
              AppStrings.manageCars,
              () => context.push(AppRoutes.cars),
            ),
            _Item(
              AppAssets.plCafes,
              AppStrings.cafeList,
              () => ref
                  .read(shellIndexProvider.notifier)
                  .select(ShellTab.branches),
            ),
            _Item(AppAssets.plFeedback, AppStrings.feedback, soon),
          ]),
          const SizedBox(height: AppSpacing.l),
          _Group([
            _Item(AppAssets.plPrivacy, AppStrings.privacyPolicy, soon),
            _Item(AppAssets.plContact, AppStrings.contactUs, soon),
            _Item(AppAssets.plHelp, AppStrings.helpSupport, soon),
            _Item(
              AppAssets.plLogout,
              AppStrings.logoutDelete,
              () => _logoutOrDelete(context, ref),
            ),
          ]),
        ],
      ),
    );
  }
}

class _Item {
  const _Item(this.icon, this.label, this.onTap);
  final String icon, label;
  final VoidCallback onTap;
}

class _Group extends StatelessWidget {
  const _Group(this.items);
  final List<_Item> items;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      soft: true,
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Column(
        children: [
          for (final it in items)
            PressableScale(
              onTap: it.onTap,
              scale: 0.98,
              semanticLabel: it.label,
              builder: (_, _) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  children: [
                    AppSvg(it.icon, width: 24, height: 24),
                    const SizedBox(width: AppSpacing.m),
                    Expanded(
                      child: Text(it.label, style: AppTypography.bodyLarge),
                    ),
                    const AppSvg(AppAssets.listChevron, width: 20, height: 20),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
