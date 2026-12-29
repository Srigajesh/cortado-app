import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_routes.dart';

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimens.dart';
import '../../../core/constants/app_durations.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/app_snackbar.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../cart/application/cart_controller.dart';
import '../application/home_controller.dart';
import '../domain/product.dart';
import 'widgets/home_header.dart';
import 'widgets/ad_carousel.dart';
import 'widgets/home_tabs.dart';
import 'widgets/product_card.dart';
import 'widgets/promo_banner.dart';
import 'widgets/reorder_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void added(String name) =>
        AppSnackbar.show(context, AppStrings.added(name));

    final products = ref.watch(homeProductsProvider);
    final usual = ref.watch(usualOrderProvider);

    return ColoredBox(
      color: AppColors.ivory,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const HomeHeader(),
                const SizedBox(height: 20),
                const FadeSlideIn(child: AdCarousel()),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.l,
                    22,
                    AppSpacing.l,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const FadeSlideIn(child: HomeTabs()),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),
                _ProductRow(
                  products: products,
                  onAdd: (p) {
                    ref.read(cartProvider.notifier).addProduct(p);
                    added(p.name);
                  },
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.l,
                    18,
                    AppSpacing.l,
                    AppSpacing.xl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const FadeSlideIn(
                        delay: AppDurations.stagger,
                        child: PromoBanner(),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Display face "Lemon Milk" is not bundled yet; bold caps stand in.
                          Text(
                            AppStrings.yourUsual,
                            style: AppTypography.labelBold.copyWith(
                              fontSize: 16,
                              letterSpacing: 0.6,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => AppSnackbar.show(
                              context,
                              AppStrings.comingSoon,
                            ),
                            child: Text(
                              AppStrings.seeAll,
                              style: AppTypography.link.copyWith(fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      FadeSlideIn(
                        delay: AppDurations.stagger * 2,
                        child: ReorderCard(
                          item: usual,
                          onReorder: () {
                            ref.read(cartProvider.notifier).addReorder(usual);
                            added(usual.name);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Horizontally scrolling product cards that cross-fade when the tab changes.
class _ProductRow extends StatelessWidget {
  const _ProductRow({required this.products, required this.onAdd});
  final List<Product> products;
  final ValueChanged<Product> onAdd;

  @override
  Widget build(BuildContext context) {
    // Extra vertical room so the card shadow isn't clipped by the list.
    return SizedBox(
      height: ProductCard.height + 32,
      child: AnimatedSwitcher(
        duration: AppDurations.normal,
        switchInCurve: AppCurves.standard,
        child: ListView.separated(
          key: ValueKey(products.first.id),
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(AppSpacing.l, 8, AppSpacing.l, 24),
          clipBehavior: Clip.none,
          physics: const BouncingScrollPhysics(),
          itemCount: products.length,
          separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.m),
          itemBuilder: (_, i) => ProductCard(
            product: products[i],
            onAdd: () => onAdd(products[i]),
            onTap: () => context.push(AppRoutes.product(products[i].id)),
          ),
        ),
      ),
    );
  }
}
